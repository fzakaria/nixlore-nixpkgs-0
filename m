From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: 0.12.0 -> 0.13.0
Date: Wed, 11 Nov 2026 20:09:01 +0000
Message-ID: <586745.c6806120192@nixpkgs.nixlore.dev>
In-Reply-To: <586745@nixpkgs.nixlore.dev>
References: <586745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586745#issuecomment-6806120192
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bumped brotli to v1.2.1 ([libjxl/libjxl#5062](https://github.com/libjxl/libjxl/pull/5062)) to mitigate [GHSA-9v8h-qqgm-4m35](https://github.com/advisories/GHSA-9v8h-qqgm-4m35)

We don't use their vendored brotli though:

https://github.com/NixOS/nixpkgs/blob/e7b217598d1919455d62863619e4c8bf251e53f0/pkgs/by-name/li/libjxl/package.nix#L106-L111
