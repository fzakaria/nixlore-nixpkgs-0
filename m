From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Thu, 28 May 2026 10:58:10 +0000
Message-ID: <521962.rc3317269559@nixpkgs.nixlore.dev>
In-Reply-To: <521962.r4380339159@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.r4380339159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3317269559
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
> @@ -34,6 +34,7 @@ let
>    meta = {
>      description = "Rhythm is just a *click* away (AppImage version for score submission and multiplayer, and binary distribution for Darwin systems)";
>      homepage = "https://osu.ppy.sh";
> +    changelog = "https://osu.ppy.sh/home/changelog/lazer/";

```suggestion
    changelog = "https://osu.ppy.sh/home/changelog/lazer/${version}";
```
