From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nix: Support local-only store
Date: Tue, 30 Jun 2026 17:47:32 +0000
Message-ID: <536721.rc3500785213@nixpkgs.nixlore.dev>
In-Reply-To: <536721.patch.d48c2f788622@nixpkgs.nixlore.dev>
References: <536721@nixpkgs.nixlore.dev> <536721.patch.d48c2f788622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536721#discussion_r3500785213
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-local-store.nix b/nixos/tests/nix-local-store.nix

Could you add an assertion to show that `nix.settings` still works?
