From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Tue, 30 Jun 2026 13:07:52 +0000
Message-ID: <536489.rc3498943186@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3493299205@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3493299205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3498943186
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-openscad-package/default.nix b/pkgs/build-support/build-openscad-package/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +          for target in ${lib.escapeShellArgs installTargets}; do
> +            # Support globs by letting Bash evaluate them if the target exists
> +            if [ -e $target ]; then
> +              cp -r $target "$targetDir/"
> +            else
> +              echo "Warning: target $target not found."
> +            fi
> +          done

I get `compgen: command not found` lol
