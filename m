From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach, firefox: apply RFC169 terminology
Date: Tue, 01 Sep 2026 00:03:06 +0000
Message-ID: <558621.rc3899550234@nixpkgs.nixlore.dev>
In-Reply-To: <558621.patch.cf6a014d171b@nixpkgs.nixlore.dev>
References: <558621@nixpkgs.nixlore.dev> <558621.patch.cf6a014d171b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558621#discussion_r3899550234
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -88,20 +88,20 @@ let
> [...]
>        # libavcodec 63: 154 (bug 2057577), uplifted to ESR 153.1 (bug 2057577).
>        ffmpegPackage = if lib.versionAtLeast browser.version "153.1" then ffmpeg_9 else ffmpeg_8;
> -      gssSupport = browser.gssSupport or false;
> -      alsaSupport = browser.alsaSupport or false;
> -      pipewireSupport = browser.pipewireSupport or false;
> -      sndioSupport = browser.sndioSupport or false;
> -      jackSupport = browser.jackSupport or false;
> +      withGSSAPI = browser.withGSSAPIt or false;

```suggestion
      withGSSAPI = browser.withGSSAPI or false;
```
[not a full review] might be a typo?
