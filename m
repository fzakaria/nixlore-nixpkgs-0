From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intiface-central: 2.6.8-unstable-2025-09-14 -> 3.0.0
Date: Tue, 03 Feb 2026 03:56:21 +0000
Message-ID: <486463.r3742795868@nixpkgs.nixlore.dev>
In-Reply-To: <486463@nixpkgs.nixlore.dev>
References: <486463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486463#pullrequestreview-3742795868
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the flutter builder support `finalAttrs`? Having four impossible-to-override derivations in the `let..in` statement isn't ideal. Having those in the main derivation body and calling them with `finalAttrs` would make downstream package changes easier.
