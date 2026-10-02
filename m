From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fresh-editor: 0.4.10 -> 0.5.2; update meta
Date: Fri, 02 Oct 2026 07:30:33 +0000
Message-ID: <568892.c5947401356@nixpkgs.nixlore.dev>
In-Reply-To: <568892@nixpkgs.nixlore.dev>
References: <568892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568892#issuecomment-5947401356
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @chillcicada Out of interest: what is the tradeoff you sought with going for `checkType = "debug";`? Just speed, or did you have other concerns? That might be worth a comment for people like me, with not so deep in rust knowhow.

In v0.5.x, the fresh use `#[cfg(debug_assertions)]` attributes to run test
