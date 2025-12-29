From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 29 Dec 2025 11:06:35 +0000
Message-ID: <470883.r3615605212@nixpkgs.nixlore.dev>
In-Reply-To: <470883@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#pullrequestreview-3615605212
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The parser and queries for Nix are still the same, I wouldn't consider it a blocker just because of performance issues that are unrelated to this update

Even if it is unrelated to updating nvim-treesitter itself, the issue happens only after moving to the main branch. So this is a blocker; the performance regression makes working with relatively big Nix files painful.
