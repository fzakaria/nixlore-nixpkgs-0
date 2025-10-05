From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Sun, 05 Oct 2025 01:11:28 +0000
Message-ID: <431371.c3368650451@nixpkgs.nixlore.dev>
In-Reply-To: <431371@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#issuecomment-3368650451
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `Function called without required argument "libgbm" at /nix/store/`

Around 4 days ago we have [replaced](https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2393427214) `mesa` with `libgbm`, to reduce the size of the referenced dependency.  
It seems that `libgbm` became independent at some point after `24.05`. May `mesa` help?
