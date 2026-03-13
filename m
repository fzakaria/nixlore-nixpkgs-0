From: "itzTheMeow" <itzTheMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.plasma-bigscreen: init at unstable-2025-07-25
Date: Fri, 13 Mar 2026 03:08:01 +0000
Message-ID: <428353.c4052167039@nixpkgs.nixlore.dev>
In-Reply-To: <428353@nixpkgs.nixlore.dev>
References: <428353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428353#issuecomment-4052167039
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into an issue where bigscreen said "Error loading Applet: package  does not exist"
I had to switch my entire system config to use nixpkgs unstable, rather than stable for plasma6 and unstable for bigscreen.
If anyone's curious, [here are my package changes](https://github.com/itzTheMeow/dotfiles/compare/4c95679a35d5369de0bed8d9ccab57c482505c1c...2eb17e4d29657638aaea7b3fe612e70b960cd852#diff-1f6308a007cd22b88a8bc488b36cca4a8a3a3e6cce7cb05af8401889664dc46b) adapted from aktowns comment.
