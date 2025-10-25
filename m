From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: 1.8.1 -> 1.9.1
Date: Sat, 25 Oct 2025 09:00:20 +0000
Message-ID: <451818.c3446309931@nixpkgs.nixlore.dev>
In-Reply-To: <451818@nixpkgs.nixlore.dev>
References: <451818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451818#issuecomment-3446309931
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the patches in https://github.com/vinegarhq/wine-builds are compatible with [wine 10.16](https://github.com/vinegarhq/wine-builds/blob/fe65c142c625871d39761dfd447525c59a6252e7/.github/workflows/wine.yml#L7C3-L7C24). So our wine from nixpkgs must match.
I tried the exact version of wine (`10.16`), however, one of the patches still fails because of missing `dlls/winex11.drv/xfixes.h` file. I couldn't yet find such a file in wine or wine-staging sources. ~~It is either generated or comes from outside.~~
