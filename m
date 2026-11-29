From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstatgrab: fix license
Date: Sun, 29 Nov 2026 21:49:15 +0000
Message-ID: <595190.rc4733331887@nixpkgs.nixlore.dev>
In-Reply-To: <595190.rc4733215909@nixpkgs.nixlore.dev>
References: <595190@nixpkgs.nixlore.dev> <595190.rc4733215909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595190#discussion_r4733331887
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libstatgrab/package.nix b/pkgs/by-name/li/libstatgrab/package.nix
> @@ -21,7 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://www.i-scream.org/libstatgrab/";
>      description = "Library that provides cross platforms access to statistics about the running system";
>      maintainers = [ ];
> -    license = lib.licenses.gpl2;
> +    license = [
> +      lib.licenses.lgpl2Plus

Done
