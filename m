From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.11.1 -> 0.12.0
Date: Sat, 25 Apr 2026 17:44:20 +0000
Message-ID: <512659.c4320205728@nixpkgs.nixlore.dev>
In-Reply-To: <512659@nixpkgs.nixlore.dev>
References: <512659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512659#issuecomment-4320205728
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar, I've tested a handful of Gotenberg's API endpoints and found that Gotenberg 8.31.0 is partially incompatible with pdfcpu >= 0.12.0. It needs an upstream Gotenberg patch to switch `-mode`/`-pages`/`-upw`/... to `--mode`/`--pages`/`--upw`.

Not surprising :). Could you please file an upstream issue? Or maybe upstream has already fixed it.
