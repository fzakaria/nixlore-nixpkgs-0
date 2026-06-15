From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsChecked, pkgsParallel, pkgsStrict, pkgsStructured: init
Date: Mon, 15 Jun 2026 21:11:36 +0000
Message-ID: <531835.c4712480358@nixpkgs.nixlore.dev>
In-Reply-To: <531835@nixpkgs.nixlore.dev>
References: <531835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531835#issuecomment-4712480358
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we plan on using this in-tree, or is it just for consumers?

This is mostly just to facilitate driving forwards the efforts of enabling those flags by default. Similar to `pkgsLLVM`: it is not used anywhere in nixpkgs (or, presumably, outside of it either).

>  These kinds of variants of `pkgs` are bad for performance.

They are gated behind `config.allowVariants`, which is set to `false` in CI (that's, for example, why I just had to update the test).
