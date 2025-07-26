From: "sivizius" <sivizius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-valgrind
Date: Sat, 26 Jul 2025 16:46:32 +0000
Message-ID: <428375.c3122152738@nixpkgs.nixlore.dev>
In-Reply-To: <428375@nixpkgs.nixlore.dev>
References: <428375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428375#issuecomment-3122152738
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jfrimmel/cargo-valgrind/issues/123 is the same error, fixed by https://github.com/jfrimmel/cargo-valgrind/pull/124. However, only for rustc v1.86.0, https://github.com/jfrimmel/cargo-valgrind/tree/2.3.2/suppressions does not know about rustc v1.88.0.
