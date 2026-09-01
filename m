From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach, firefox: apply RFC169 terminology
Date: Tue, 01 Sep 2026 22:25:17 +0000
Message-ID: <558621.rc3908960816@nixpkgs.nixlore.dev>
In-Reply-To: <558621.patch.cf6a014d171b@nixpkgs.nixlore.dev>
References: <558621@nixpkgs.nixlore.dev> <558621.patch.cf6a014d171b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558621#discussion_r3908960816
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -88,20 +88,20 @@ let
>      }:
>  
>      let
> -      ffmpegSupport = browser.ffmpegSupport or false;

There are some references to `browser.ffmpegSupport` and some other flags in `firefox-bin`. As I understand, unless they are also updated for new naming, `firefox-bin` may lose some functionality.

Also `thunderbird-bin`, `floorp-bin`, `librewolf-bin`... Also `firefoxpwa-unwrapped` fails to evaluate.
