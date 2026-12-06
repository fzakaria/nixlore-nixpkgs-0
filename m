From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meilisearch: missing build information
Date: Sun, 06 Dec 2026 19:48:43 +0000
Message-ID: <484141.c7463724429@nixpkgs.nixlore.dev>
In-Reply-To: <484141@nixpkgs.nixlore.dev>
References: <484141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484141#issuecomment-7463724429
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also `VERGEN_GIT_BRANCH`. Point-of-use is here: https://github.com/meilisearch/meilisearch/blob/2fae081e650eca6f1ad8a940aebd4863bf867944/crates/build-info/src/lib.rs#L14-L18

Found this issue picking something open at random, and I've created #598155 to resolve it.

This doesn't include `VERGEN_GIT_BRANCH`, because we're building from a tagged release rather than a branch, but it does cover the other metadata mentioned here.
