From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: add clang, fix update script, add myself as maintainer
Date: Wed, 29 Jul 2026 20:01:14 +0000
Message-ID: <546168.c5122858038@nixpkgs.nixlore.dev>
In-Reply-To: <546168@nixpkgs.nixlore.dev>
References: <546168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546168#issuecomment-5122858038
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Was this even tested?
> 
> Yes it was, however it seems to be flaky. Will investigate.

Well, it's missing Python 3 and looking at the LLVM packages it's missing much more. Also seems quite a bit of work. Maybe it would make much more sense basing this on the `llvm_xx` derivations and adjust things as needed? Though, I haven't tried adding packages and seeing how far I come.
