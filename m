From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: trilium-desktop (nixos-26.05)
Date: Fri, 31 Jul 2026 22:30:29 +0000
Message-ID: <546491.c5148007783@nixpkgs.nixlore.dev>
In-Reply-To: <546491@nixpkgs.nixlore.dev>
References: <546491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546491#issuecomment-5148007783
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While that technically fulfils the definition of "stable", it's also useless in practice.

One could in theory overwrite that warning by allowing the unsafe package ;). But I agree, just updating it on stable ignoring the breaking changes seems also better to me.

But I want to remark that when the `trilium-desktop` package gets backported, maybe also the `trilium-server` package should be backported as well? As I think some users of nixpkgs will have the assumption that when server & client are both running NixOS stable, then both their versions are at least sync compatible. And this is not the case with v0.102.2 & v0.104.0.
