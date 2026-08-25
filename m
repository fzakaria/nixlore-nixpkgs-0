From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Tue, 25 Aug 2026 00:26:55 +0000
Message-ID: <555814.c5403301635@nixpkgs.nixlore.dev>
In-Reply-To: <555814@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#issuecomment-5403301635
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed history to a single commit per the one-commit-per-PR convention. Content since your review of `8938a54c`: the `electron_43` bump (previously a separate commit) and a fix for the missing `.desktop` entry (`symlinkJoin` doesn't run `copyDesktopItems`, so the desktop item is merged into `paths` now — verified installed in the built output on x86_64 and aarch64).
