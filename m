From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking/firewall-nftables: add extraInputRulesEarly to enable drop rules
Date: Sun, 17 Aug 2025 13:16:26 +0000
Message-ID: <432491.c3194381384@nixpkgs.nixlore.dev>
In-Reply-To: <432491@nixpkgs.nixlore.dev>
References: <432491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432491#issuecomment-3194381384
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You would have these default rules being added to the `extraRules` with a small order. For example, `security.sudo.extraRules` use this apporach:
https://github.com/NixOS/nixpkgs/blob/ad7196ae55c295f53a7d1ec39e4a06d922f3b899/nixos/modules/security/sudo.nix#L229-L262
which is introduced in 23.11:
https://github.com/NixOS/nixpkgs/blob/cfe341458b83ee0680b9e9de4afc235f1b7da985/nixos/doc/manual/release-notes/rl-2311.section.md?plain=1#L523-L526
