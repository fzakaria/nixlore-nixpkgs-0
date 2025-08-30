From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm: fix build via `-enable-gmp-cflags=false`
Date: Sat, 30 Aug 2025 10:25:15 +0000
Message-ID: <437237.c3239173537@nixpkgs.nixlore.dev>
In-Reply-To: <437237@nixpkgs.nixlore.dev>
References: <437237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437237#issuecomment-3239173537
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure this is the right fix, see my [comment](https://github.com/NixOS/nixpkgs/issues/437228#issuecomment-3238386373).

Thanks a lot for actually running the full bisection; I marked this PR as draft until we decide in #437228 how to best proceed (as potentially, in the end, no change to ecm might be necessary at all).
