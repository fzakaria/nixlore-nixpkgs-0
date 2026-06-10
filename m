From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: move settings to a separate file
Date: Wed, 10 Jun 2026 20:22:00 +0000
Message-ID: <530490.c4674111505@nixpkgs.nixlore.dev>
In-Reply-To: <530490@nixpkgs.nixlore.dev>
References: <530490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530490#issuecomment-4674111505
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sounds good, will try tomorrow morning
> 
> or would it better fit a separate PR?

I think this PR is good as-is, and a move to `treefmt.withConfig` could be a separate change. I only mentioned it as it seemed topical.

We'd need to wait for `(treefmt.withConfig ...).check` to make it to a nixpkgs-unstable build and bump the ci-pinned nixpkgs first anyway. And check for buy-in from the rest of the CI team.
