From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonflydb: 0.1.0 -> 1.34.2
Date: Fri, 17 Oct 2025 21:01:24 +0000
Message-ID: <452792.rc2441244762@nixpkgs.nixlore.dev>
In-Reply-To: <452792.patch.c3f511b9e678@nixpkgs.nixlore.dev>
References: <452792@nixpkgs.nixlore.dev> <452792.patch.c3f511b9e678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452792#discussion_r2441244762
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonflydb/package.nix b/pkgs/by-name/dr/dragonflydb/package.nix
> @@ -112,6 +278,9 @@ stdenv.mkDerivation {
>      homepage = "https://dragonflydb.io/";
>      license = licenses.bsl11;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ yureien ];
> +    maintainers = with maintainers; [
> +      typedrat

You are a brave soul.
