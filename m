From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.21.0
Date: Fri, 16 Jan 2026 04:23:20 +0000
Message-ID: <480523.rc2696850283@nixpkgs.nixlore.dev>
In-Reply-To: <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev> <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523#discussion_r2696850283
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    chmod +x $out/bin/mole
> +    cp -r lib $out/bin/
> +
> +    # Install pre-built Go binaries
> +    tar -xzf ${binaries.${stdenvNoCC.hostPlatform.system}} -C $out/bin
> +
> +    # Wrap script with dependencies
> +    wrapProgram $out/bin/mole \

write this to script
