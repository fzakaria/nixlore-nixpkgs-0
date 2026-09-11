From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bun: 1.3.13 -> 1.4.2 with resolution of downstream package failures
Date: Fri, 11 Sep 2026 13:36:43 +0000
Message-ID: <556047.c5635234146@nixpkgs.nixlore.dev>
In-Reply-To: <556047@nixpkgs.nixlore.dev>
References: <556047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556047#issuecomment-5635234146
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I strongly suggest Nixpkgs enforce this rule:

**All package initialization PRs must run full `nixpkgs-review` on all `platforms` that this package claims in its `meta`.**

[`cyberstrike`](https://github.com/NixOS/nixpkgs/pull/537224) and previously [`pyopenjtalk-plus`](https://github.com/NixOS/nixpkgs/pull/556403) all failed to build on `aarch64-linux` due to not respecting this rule.
