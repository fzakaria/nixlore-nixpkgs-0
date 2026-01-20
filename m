From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tor: fixes
Date: Tue, 20 Jan 2026 16:59:40 +0000
Message-ID: <482005.rc2709251970@nixpkgs.nixlore.dev>
In-Reply-To: <482005.patch.49dc4455a628@nixpkgs.nixlore.dev>
References: <482005@nixpkgs.nixlore.dev> <482005.patch.49dc4455a628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482005#discussion_r2709251970
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix

One concern is that should we try to announce this in any way. Because there were some partially-working setups that no longer work at all.

I would argue that is better overall. But it would be nice to try and let people know so that they can upgrade gracefully rather than being surprised when their onion service stops working.
