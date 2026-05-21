From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: remove fop dependency and correctly generate HTML doc
Date: Thu, 21 May 2026 21:50:46 +0000
Message-ID: <522762.c4513064030@nixpkgs.nixlore.dev>
In-Reply-To: <522762@nixpkgs.nixlore.dev>
References: <522762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522762#issuecomment-4513064030
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 522762` Commit: `83c59da4dae0ae2d784ce2439ad45fb6ff048741`
> 
> ### `aarch64-darwin`
> ❌ 32 packages failed to build:
> 
> ✅ 4 packages built:
> * igraph
> * igraph.dev
> * igraph.doc
> * libleidenalg

I'm pretty sure the 32 broken packages are broken on Darwin without this PR. Note that the `aarch64-linux` build works correctly.
