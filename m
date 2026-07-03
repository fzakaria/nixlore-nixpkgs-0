From: "fstracke" <fstracke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsjtz: 2.0.16 -> 2.0.9
Date: Fri, 03 Jul 2026 12:58:06 +0000
Message-ID: <538113.rc3519990921@nixpkgs.nixlore.dev>
In-Reply-To: <538113.patch.48c248edae33@nixpkgs.nixlore.dev>
References: <538113@nixpkgs.nixlore.dev> <538113.patch.48c248edae33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538113#discussion_r3519990921
X-GitHub-Login: fstracke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
> @@ -7,13 +7,13 @@
>  wsjtx.overrideAttrs (
>    finalAttrs: old: {
>      pname = "wsjtz";
> -    version = "2.0.16";

This is a version downgrade it seems. 2.0.16 was only just released last week.
