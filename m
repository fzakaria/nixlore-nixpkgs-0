From: "Zirconium419122" <Zirconium419122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Sat, 20 Jun 2026 10:44:56 +0000
Message-ID: <524003.rc3446011944@nixpkgs.nixlore.dev>
In-Reply-To: <524003.rc3422628255@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev> <524003.rc3422628255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#discussion_r3446011944
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam/package.nix b/pkgs/by-name/op/openfoam/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +            export PATH='${
> +              lib.makeBinPath [
> +                paraview
> +              ]
> +            }:$PATH'
> +
> +            source '$OUT_DIR/etc/bashrc'

That sadly doesn't work, as sourcing `etc/bashrc` fails.
