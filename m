From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dexter: modernize
Date: Sat, 12 Sep 2026 00:19:27 +0000
Message-ID: <562412.rc3994372689@nixpkgs.nixlore.dev>
In-Reply-To: <562412.patch.78e582b99d3f@nixpkgs.nixlore.dev>
References: <562412@nixpkgs.nixlore.dev> <562412.patch.78e582b99d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562412#discussion_r3994372689
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dexter/package.nix b/pkgs/by-name/de/dexter/package.nix
> @@ -22,7 +25,6 @@ buildGoModule (finalAttrs: {
>  
>    ldflags = [
>      "-s"
> -    "-w"

Why remove disabling of DWARF generation?
