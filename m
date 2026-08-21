From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actual-client: bump electron to v42
Date: Fri, 21 Aug 2026 19:05:06 +0000
Message-ID: <555167.rc3832938924@nixpkgs.nixlore.dev>
In-Reply-To: <555167.patch.b1306cf97469@nixpkgs.nixlore.dev>
References: <555167@nixpkgs.nixlore.dev> <555167.patch.b1306cf97469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555167#discussion_r3832938924
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -161,6 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.mit;
>      platforms = with lib.platforms; linux ++ darwin;
>      maintainers = [
> +      lib.maintainers.PerchunPak

I'd like to be notified on package updates
