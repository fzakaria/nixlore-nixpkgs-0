From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Wed, 15 Oct 2025 17:06:16 +0000
Message-ID: <450602.c3407452846@nixpkgs.nixlore.dev>
In-Reply-To: <450602@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#issuecomment-3407452846
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also: looking back at [the last nixpkgs-review](https://github.com/NixOS/nixpkgs/pull/450602#issuecomment-3392311756), we also had build failures for `python3Packages.llama-index-readers-docling`, `streamcontroller`, and x86_64-darwin had 194 failures(!). I'm assuming these are already failing on master and aren't related to this PR?

- `python3Packages.llama-index-readers-docling` is already failing on `master`.
- `streamcontroller` seems like a false negative - built for me just now.
- The 194 x86_64-darwin failures seem too like a false negative - it's impossible there will be such a large gap between it and `aarch64-darwin`. I observed that twice already, even with a single package modified in a PR - something in the community's `x86_64-darwin` is a bit flaky.
