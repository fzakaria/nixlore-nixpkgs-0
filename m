From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/problems: use generated problems for legacy field values
Date: Mon, 19 Oct 2026 18:27:06 +0000
Message-ID: <557381.c6274296381@nixpkgs.nixlore.dev>
In-Reply-To: <557381@nixpkgs.nixlore.dev>
References: <557381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557381#issuecomment-6274296381
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow, this causes `meta.broken = true` and `problems.broken` to disappear with `allowBroken = true` in the Nixpkgs config. This surely can't be the intention? It's still useful meta data which may be useful to query. In particular, it would be useful to be able to inspect the meta data even when the broken problem is ignored – without tryEval.
