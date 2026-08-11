From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasher: fix version, license; use hash
Date: Tue, 11 Aug 2026 18:46:40 +0000
Message-ID: <546910.rc3760783519@nixpkgs.nixlore.dev>
In-Reply-To: <546910.rc3673104875@nixpkgs.nixlore.dev>
References: <546910@nixpkgs.nixlore.dev> <546910.rc3673104875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546910#discussion_r3760783519
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dasher/package.nix b/pkgs/by-name/da/dasher/package.nix
> @@ -65,7 +65,7 @@ stdenv.mkDerivation {
>    meta = {
>      homepage = "https://www.inference.org.uk/dasher/";
>      description = "Information-efficient text-entry interface, driven by natural continuous pointing gestures";
> -    license = lib.licenses.gpl2Only;
> +    license = lib.licenses.gpl2Plus;

@MiniHarinn After talking with one of the maintainers, he clarified that you were right.  They just went with GPL2 because that's what "GPL" meant at the time (before GPL3), without worrying too much about what the future of the license itself (we're programmers, not lawyers, after all).
