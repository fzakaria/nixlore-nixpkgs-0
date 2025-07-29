From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-valgrind: add rustc-1.88 suppressions
Date: Tue, 29 Jul 2025 11:51:04 +0000
Message-ID: <429035.c3132117658@nixpkgs.nixlore.dev>
In-Reply-To: <429035@nixpkgs.nixlore.dev>
References: <429035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429035#issuecomment-3132117658
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I never worked with "supressions" (don't even know what it is), so I do not have an opinion on this.

As far as I understand, this suppresses memory leaks valgrind finds in a given location. At least that is the effect here, the memory leak in the rust std library is not being reported after adding the supression file to `cargo-valgrind`.
