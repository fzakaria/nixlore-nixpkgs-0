From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yggdrasil: refactor
Date: Mon, 22 Sep 2025 06:58:39 +0000
Message-ID: <444604.rc2366904584@nixpkgs.nixlore.dev>
In-Reply-To: <444604.patch.2245c43b61a8@nixpkgs.nixlore.dev>
References: <444604@nixpkgs.nixlore.dev> <444604.patch.2245c43b61a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444604#discussion_r2366904584
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/yggdrasil.nix b/nixos/tests/yggdrasil.nix
> @@ -1,11 +1,15 @@
>  let

Can we keep the same key material for alice and bob, maybe convert alice's to the new representation, and prepare bobs in the old format (to simulate persistent keys not changing with this PR)?
