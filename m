From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "pkgs-lib/formats: Use .attrs.json directly for TOML"
Date: Tue, 23 Jun 2026 15:18:32 +0000
Message-ID: <534615.r4554568923@nixpkgs.nixlore.dev>
In-Reply-To: <534615@nixpkgs.nixlore.dev>
References: <534615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534615#pullrequestreview-4554568923
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> reverted in haste since TOML cannot serialize null value anyway.

Good point. If `formats.toml` wasn't meant to support null values then reverting wasn't needed (in hindsight).

In general (and without hindsight), it's still good to revert quickly and then later discuss finer details in a reapply PR, without feeling rushed to fix potential issues.

(Reverting a PR doesn't necessarily mean that PR was bad)
