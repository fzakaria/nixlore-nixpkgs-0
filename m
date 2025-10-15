From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Wed, 15 Oct 2025 16:10:18 +0000
Message-ID: <450602.r3341115841@nixpkgs.nixlore.dev>
In-Reply-To: <450602@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#pullrequestreview-3341115841
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK I wrote a decent comment near the `doInstallCheck = false;` line in the keymap-drawer override

Great, these kinda "justification", "motivation", and "context" comments are always useful!

> please verify that it functions correctly

I've tested this and it seems to be working for keymap-drawer: https://github.com/MattSturgeon/glove80-config/pull/25

---

My review comments are now focused on understanding some of your decisions and/or suggestions for things like minor cleanup.

Also: looking back at [the last nixpkgs-review](https://github.com/NixOS/nixpkgs/pull/450602#issuecomment-3392311756), we also had build failures for `python3Packages.llama-index-readers-docling`, `streamcontroller`, and x86_64-darwin had 194 failures(!). I'm assuming these are already failing on master and aren't related to this PR?
