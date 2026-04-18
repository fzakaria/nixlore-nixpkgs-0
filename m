From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lupa: 2.7 -> 2.8
Date: Sat, 18 Apr 2026 18:16:37 +0000
Message-ID: <510989.r4134877175@nixpkgs.nixlore.dev>
In-Reply-To: <510989@nixpkgs.nixlore.dev>
References: <510989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510989#pullrequestreview-4134877175
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes the `aarch64-linux` build ([Hydra](https://hydra.nixos.org/build/326415651/nixlog/2)). ax-platform is known to be flaky.

Should be low-risk given the [upstream diff](https://github.com/scoder/lupa/compare/lupa-2.7...lupa-2.8).

Reviewed-by: thunze <thunze@users.noreply.github.com>
