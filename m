From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Fri, 19 Sep 2025 20:33:08 +0000
Message-ID: <443828.rc2364474511@nixpkgs.nixlore.dev>
In-Reply-To: <443828.r3247019533@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev> <443828.r3247019533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#discussion_r2364474511
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-tabs/package.nix b/pkgs/by-name/md/mdbook-tabs/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  cargoHash = "sha256-/UM85Lhq52MFTjczPRuXENPJOQkjiHLWGPPW/VD9kBQ=";
> +
> +  nativeBuildInputs = [
> +    perl
> +  ];
> +
> +  meta = with lib; {

Could you add a mainProgram? Also you should add yourself as the maintainer. https://github.com/redianthus/nixpkgs/tree/master/pkgs#meta-attributes
