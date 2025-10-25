From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: 1.8.1 -> 1.9.1
Date: Sat, 25 Oct 2025 09:47:28 +0000
Message-ID: <451818.c3446437624@nixpkgs.nixlore.dev>
In-Reply-To: <451818@nixpkgs.nixlore.dev>
References: <451818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451818#issuecomment-3446437624
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that the patches in [vinegarhq/wine-builds](https://github.com/vinegarhq/wine-builds?rgh-link-date=2025-10-25T09%3A00%3A20Z) are compatible with [wine 10.16](https://github.com/vinegarhq/wine-builds/blob/fe65c142c625871d39761dfd447525c59a6252e7/.github/workflows/wine.yml#L7C3-L7C24). So our wine from nixpkgs must match.

Our wine version is now 10.17. I double checked and everything still looks fine.

> I tried the exact version of wine (`10.16`), however, one of the patches still fails because of missing `dlls/winex11.drv/xfixes.h` file. I couldn't yet find such a file in wine or wine-staging sources. It is either generated or comes from outside.

That file is added by the patch though. So I'm gonna try and build this again, rebased on top of master.
