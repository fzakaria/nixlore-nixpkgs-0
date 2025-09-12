From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/*: fix docs to use "returns" instead of "return"
Date: Fri, 12 Sep 2025 17:46:45 +0000
Message-ID: <442388.c3286313952@nixpkgs.nixlore.dev>
In-Reply-To: <442388@nixpkgs.nixlore.dev>
References: <442388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442388#issuecomment-3286313952
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cherry-picking and applying a function are very similar tasks.

Rhetorical comparisons (like commit messages or cherry-picking) can be interesting, but they aren’t the basis for reference documentation style. For that we agreed to follow Diátaxis, which prescribes descriptive, present-tense statements. That’s also the convention in most major projects (Python, Rust, etc.), so “Returns …” is the clearest and most consistent choice.

[Rust example](https://doc.rust-lang.org/src/core/option.rs.html#626)
