From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:12:26 +0000
Message-ID: <552698.r4940848968@nixpkgs.nixlore.dev>
In-Reply-To: <552698@nixpkgs.nixlore.dev>
References: <552698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552698#pullrequestreview-4940848968
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Same question as to all other of your recent PRs that enable `strictDeps`, does the output meaningfully change? I.e. does `nix store make-content-addressed` give the same output before and after?

From personal experience, `strictDeps` occasionally stops bash from being picked up by shebang patching and requires something like adding `bashNonInteractive` to `buildInputs`. Or other similar issues that do not cause build failures, but might manifest later, at runtime.
