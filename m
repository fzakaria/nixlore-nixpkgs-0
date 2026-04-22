From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qlever: init at 0.5.46
Date: Wed, 22 Apr 2026 06:28:26 +0000
Message-ID: <512128.rc3121974645@nixpkgs.nixlore.dev>
In-Reply-To: <512128.patch.ad31310d8f71@nixpkgs.nixlore.dev>
References: <512128@nixpkgs.nixlore.dev> <512128.patch.ad31310d8f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512128#discussion_r3121974645
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ql/qlever/package.nix b/pkgs/by-name/ql/qlever/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +
> +  passthru.deps = {
> +    fsst = fetchFromGitHub {
> +      owner = "cwida";
> +      repo = "fsst";
> +      rev = "b228af6356196095eaf9f8f5654b0635f969661e";
> +      hash = "sha256-XuE/nalt2HEYaII9NytUs0rCLGHOUFEclO+0h7pu4V0=";
> +    };

I think adding an update script for handling these dependency bumps would be good.
