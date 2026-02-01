From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: move qt6 applications to by-name, part 2
Date: Sun, 01 Feb 2026 14:48:28 +0000
Message-ID: <485734.rc2751321881@nixpkgs.nixlore.dev>
In-Reply-To: <485734.patch.f0450cc21f9c@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev> <485734.patch.f0450cc21f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734#discussion_r2751321881
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11030,8 +11030,6 @@ with pkgs;
>  
>    plover = recurseIntoAttrs (libsForQt5.callPackage ../applications/misc/plover { });
>  
> -  pokefinder = qt6Packages.callPackage ../tools/games/pokefinder { };

This is the same as https://github.com/NixOS/nixpkgs/pull/483842/commits/fccb58273a86ac7a8011af4543b2a732c6e3920f, I think we can remove it from this PR in favor of #483842.
