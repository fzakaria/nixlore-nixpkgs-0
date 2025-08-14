From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/tests/test-with-nix: run misc.nix and fetchers.nix tests in the derivation
Date: Thu, 14 Aug 2025 20:08:27 +0000
Message-ID: <433729.r3121981978@nixpkgs.nixlore.dev>
In-Reply-To: <433729@nixpkgs.nixlore.dev>
References: <433729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433729#pullrequestreview-3121981978
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM – it seems like stuff was accidentally added outside of the derivation here as part of years of churn (e.g. https://github.com/NixOS/nixpkgs/pull/64563) – but maybe we should just drop `check-eval.nix` entirely.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
