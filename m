From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Add option to auto vacuum the Nix DB
Date: Wed, 10 Dec 2025 14:30:50 +0000
Message-ID: <435438.c3637363808@nixpkgs.nixlore.dev>
In-Reply-To: <435438@nixpkgs.nixlore.dev>
References: <435438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435438#issuecomment-3637363808
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm torn on whether this should be followed through with.

Cons:
- Yet another configuration option, with subtle trade-offs
- Works in the default case, may be useless for fancier setups (see: [what if custom `stateDir`](https://github.com/NixOS/nixpkgs/pull/435438#discussion_r2606550671)) and need custom implementation anyway

Pros:
- Just does the thing, which some experts need and use

I guess it's fine if we document it properly so it doesn't raise a lot more questions that it answers, and keep it open-ended so people can bolt on their wishlist later without blocking this PR.
