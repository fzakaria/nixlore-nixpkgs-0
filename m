From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overused-grotesk: init at 0.5-alpha.2
Date: Mon, 10 Aug 2026 11:29:39 +0000
Message-ID: <548371.rc3749054433@nixpkgs.nixlore.dev>
In-Reply-To: <548371.patch.821d02ef62c4@nixpkgs.nixlore.dev>
References: <548371@nixpkgs.nixlore.dev> <548371.patch.821d02ef62c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548371#discussion_r3749054433
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overused-grotesk/package.nix b/pkgs/by-name/ov/overused-grotesk/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ installFonts ];
> +
> +  sourceRoot = "${src.name}/ttf";
> +
> +  meta = {
> +    homepage = "https://github.com/RandomMaerks/Overused-Grotesk";

please use the GitHub Pages site you linked in the PR & maybe point changelog to the release(s)
