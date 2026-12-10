From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awscrt: link system aws libraries
Date: Thu, 10 Dec 2026 05:52:19 +0000
Message-ID: <596784.c7576580962@nixpkgs.nixlore.dev>
In-Reply-To: <596784@nixpkgs.nixlore.dev>
References: <596784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596784#issuecomment-7576580962
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `AWS_CRT_BUILD_USE_SYSTEM_LIBS` implies `AWS_CRT_BUILD_USE_SYSTEM_LIBCRYPTO`, which is good.
> 
> Does it use openssl? I would have expected aws-lc in buildInputs.

It does need one of the two. I added a commit to https://github.com/NixOS/nixpkgs/pull/600168.
