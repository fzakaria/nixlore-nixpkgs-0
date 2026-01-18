From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] at-spi2-core: 2.58.2 -> 2.58.3
Date: Sun, 18 Jan 2026 14:38:56 +0000
Message-ID: <481300.c3765363398@nixpkgs.nixlore.dev>
In-Reply-To: <481300@nixpkgs.nixlore.dev>
References: <481300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481300#issuecomment-3765363398
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, `at-spi2-core/package.nix` is still using `rec {}` instead of `(finalAttrs: {})`. Should I handle that in this PR or create a new one?

cleanups in same pr but different commit are fine. When the cleanups are trivial (do not make the individual changes unclear in the diff) and are unlikely to need to be reverted independently, I sometimes do not even bother with a separate commit.
