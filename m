From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_5_10
Date: Fri, 08 Aug 2025 16:40:11 +0000
Message-ID: <428118.c3168645310@nixpkgs.nixlore.dev>
In-Reply-To: <428118@nixpkgs.nixlore.dev>
References: <428118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428118#issuecomment-3168645310
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This [got fixed](https://hydra.nixos.org/build/304259786) by the latest staging cycle, so I'm taking the liberty to close this issue.  Please reopen if you think there's still something to do.

For the record: The problem got fixed with https://github.com/NixOS/nixpkgs/pull/425034 , which is a backport of https://github.com/NixOS/nixpkgs/pull/410319 .  Without the latter, linux 5.10 would also fail on master.
