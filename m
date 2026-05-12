From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: use the bundled Electron in Obsidian binary instead of from nixpkgs
Date: Tue, 12 May 2026 19:55:22 +0000
Message-ID: <519466.c4434253467@nixpkgs.nixlore.dev>
In-Reply-To: <519466@nixpkgs.nixlore.dev>
References: <519466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519466#issuecomment-4434253467
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand this PR fixes a real problem, however I'm not sure how I feel about switching to a binary distribution of Electron (that is being binary-patched anyway, by the derivation), instead of relying on the one built by Hydra.

> A known one is https://forum.obsidian.md/t/keyboard-triggered-context-menu-does-not-show-spell-suggestions/114141

I read through the discussion, but I haven't seen any mentions made by the maintainers about custom patches made on Electron. While Electron is MIT-licensed (hence Obsidian's team is not forced to release the source code with their modifications) I am sure they have interest in upstreaming any improvements they make to it.

Have you tried keeping the other changes you made in this PR, but keeping `electron_39`?
