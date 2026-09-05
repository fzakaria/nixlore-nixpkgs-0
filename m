From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bun: 1.3.13 -> 1.4.2 with resolution of downstream package failures
Date: Sat, 05 Sep 2026 11:40:18 +0000
Message-ID: <556047.c5551521618@nixpkgs.nixlore.dev>
In-Reply-To: <556047@nixpkgs.nixlore.dev>
References: <556047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556047#issuecomment-5551521618
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted `convertx` change. The `nixpkgs-review` result shown above demonstrates that the review will pass if `convertx` is skipped. In practice, `convertx` build will fail on `aarch64-linux` due to the unrelated reason stated above.

Almost downstream packages can build. And the ones don't build are either resolved or explained to be unrelated with Bun.
