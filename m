From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.61.1 -> 1.62.1
Date: Fri, 07 Aug 2026 17:56:34 +0000
Message-ID: <548711.rc3737755504@nixpkgs.nixlore.dev>
In-Reply-To: <548711.rc3730841717@nixpkgs.nixlore.dev>
References: <548711@nixpkgs.nixlore.dev> <548711.rc3730841717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548711#discussion_r3737755504
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/browsers.json b/pkgs/development/web/playwright/browsers.json
> @@ -2,39 +2,33 @@
> [...]
>        "title": "WebKit"
>      },
>      "ffmpeg": {
> -      "revision": "1011",
> -      "revisionOverrides": {
> -        "mac12": "1010",
> -        "mac12-arm64": "1010"
> -      }

Ahhh @Pentusha added this to `playwright-web-flake` in https://github.com/pietdevries94/playwright-web-flake/pull/22.

Any reason we DON'T use `revisionOverrides` in Nixpkgs? @Pentusha any thoughts on this?
