From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libheif: backport fix for CVE-2025-68431, finalAttrs
Date: Thu, 22 Jan 2026 08:07:29 +0000
Message-ID: <482461.c3783073223@nixpkgs.nixlore.dev>
In-Reply-To: <482461@nixpkgs.nixlore.dev>
References: <482461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482461#issuecomment-3783073223
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It can be updated to 1.21 on `master`, yes?

No, currently not. 1.21 introduced quite a few breaking changes that resulted in quite a lot of packages breaking. It is currently infeasable for me to update to 1.21 on unstable till all of those updates roll in. 
> 
> This should just target 25.11. Please also split the `finalAttrs` change into its own commit, if possible.

It would probably be better if I targeted both due to 1.21 support being quite off.

Also what are the exact criteria for split vs squashed commits? I thought we generally squashed simple changes to a single package together to save on commit count?
