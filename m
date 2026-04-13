From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Mon, 13 Apr 2026 14:39:22 +0000
Message-ID: <498887.c4237231883@nixpkgs.nixlore.dev>
In-Reply-To: <498887@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#issuecomment-4237231883
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sciencentistguy @kaynetik I've briefly looked into what it would take to enable launchd support on Darwin, but I couldn't find any package that does this already. Only [home-manager and nix-darwin](https://mynixos.com/search?q=launchd) appear to support this. Admittedly, I know nothing about nix-darwin and I'm not a macOS user.

If atuin works both on Linux and macOS in general with the current state, can we go ahead and merge this PR, and someone who has enough launchd and macOS expertise could work on a follow-up PR, maybe?
