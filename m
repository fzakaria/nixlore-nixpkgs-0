From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Thu, 10 Dec 2026 10:57:27 +0000
Message-ID: <599980.c7583685196@nixpkgs.nixlore.dev>
In-Reply-To: <599980@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#issuecomment-7583685196
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So I misread the diff and the other checks still run in bash.
> > I still don't see the benefit here of adding one such check into stc and keeping the others in bash.
> 
> You also can't expect him to rewrite all the checks in Rust.

I don't, I'm fine with them in bash as they currently are.
