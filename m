From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {opencode,opencode-desktop}: 1.4.11 -> 1.14.19
Date: Mon, 20 Apr 2026 21:37:37 +0000
Message-ID: <511588.c4284450297@nixpkgs.nixlore.dev>
In-Reply-To: <511588@nixpkgs.nixlore.dev>
References: <511588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511588#issuecomment-4284450297
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No need to add `--filter ./` which includes the root package. Upstream uses `--filter !./` to exclude the root package.

The build fails otherwise, because the build script now imports Prettier at runtime and that's only included if you grab the root package.

As for the rest, all fair points. Pushing a fix momentarily, along with chasing the 1.14.19 bump.
