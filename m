From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: 13.2.0 -> 14.2.0
Date: Mon, 27 Apr 2026 14:46:46 +0000
Message-ID: <472110.c4327927012@nixpkgs.nixlore.dev>
In-Reply-To: <472110@nixpkgs.nixlore.dev>
References: <472110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472110#issuecomment-4327927012
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, it wasn't a merge commit I `fetchpatch`ed.. Anyway, evidently the `aarch64-linux` and `aarch64-darwin` issues are both fixed.

As for the commit separation, I kind of like it how things are separated now, but we can wait for a new upstream release as it should reach us soon, [according to them](https://github.com/xtensor-stack/xsimd/issues/1232#issuecomment-4327865833).
