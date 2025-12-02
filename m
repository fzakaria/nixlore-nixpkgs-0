From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: add tests
Date: Tue, 02 Dec 2025 21:36:47 +0000
Message-ID: <467255.c3604070169@nixpkgs.nixlore.dev>
In-Reply-To: <467255@nixpkgs.nixlore.dev>
References: <467255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467255#issuecomment-3604070169
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this already covered by this? https://github.com/NixOS/nixpkgs/blob/600cef95b274458fd291ada9d2bbf78c63c9987c/nixos/tests/all-tests.nix#L575-L578

You might just want to copy what's defined for `nftables` instead: https://github.com/NixOS/nixpkgs/blob/431390809f0b67ac6fb7bb0c762050491498ff4b/pkgs/os-specific/linux/nftables/default.nix#L81
