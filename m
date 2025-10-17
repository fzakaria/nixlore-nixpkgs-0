From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonflydb: 0.1.0 -> 1.34.2
Date: Fri, 17 Oct 2025 21:18:26 +0000
Message-ID: <452792.rc2441273159@nixpkgs.nixlore.dev>
In-Reply-To: <452792.rc2441244762@nixpkgs.nixlore.dev>
References: <452792@nixpkgs.nixlore.dev> <452792.rc2441244762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452792#discussion_r2441273159
X-GitHub-Login: typedrat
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

We're standardizing on using Nix for our development environment at work, and well... That means we need all of our runtime dependencies to be up to date in nixpkgs. 

Thankfully, I think that most updates in the future will be more or less mechanical tweaks to the patch files. (Famous last words?)
