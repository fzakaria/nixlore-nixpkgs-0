From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim_builder: add __structuredAttrs compat
Date: Thu, 14 May 2026 14:26:59 +0000
Message-ID: <519915.c4451583081@nixpkgs.nixlore.dev>
In-Reply-To: <519915@nixpkgs.nixlore.dev>
References: <519915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519915#issuecomment-4451583081
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does this make buildNimPackage support finalAttrs or do I still need to do that?
> 
> This just changes how `nim_builder` access the attributes in the case of `__structuredAttrs = true`.

Oh wait this is related to `lib.extendDerivation` in `buildNimPackage`. Ignore the comment, I don't really know where I got that comment from. 😆 
> 
> Also, doesn't it already support `finalAttrs`? Several of the packages using `buildNimPackage` already in `nixpkgs` make use of `finalAttrs`.

It still needs `lib.extendDerivation` I think.
