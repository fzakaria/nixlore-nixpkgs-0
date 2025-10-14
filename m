From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add 'index' to module.args of listOf submodule
Date: Tue, 14 Oct 2025 22:31:41 +0000
Message-ID: <445774.c3403824571@nixpkgs.nixlore.dev>
In-Reply-To: <445774@nixpkgs.nixlore.dev>
References: <445774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445774#issuecomment-3403824571
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the list concatenation.

- https://github.com/NixOS/nixpkgs/pull/452088 has an O(n log n) concatenation that you could do afterwards. Just return a linked list from the `foldl'`. Probably bad constant factor because of the extra allocations fwiw.
