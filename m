From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Wed, 04 Nov 2026 16:15:11 +0000
Message-ID: <583203.c6635719039@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6635719039
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 9\. could this commit be relevant?
>         in changlog 7.3 https://cdn.kernel.org/pub/linux/kernel/v7.x/ChangeLog-7.3
>         ```
>         commit 2f204fe718f5bf519013cc2536ad7bb2cbb51661
>         Author: Eric Biggers <ebiggers@kernel.org>
>         Date:   Mon Jun 22 16:48:03 2026 -0700
>         
>             crypto: af_alg - Add af_alg_restrict sysctl, defaulting to 1
>             (...)
>         ```
Nice catch! This seems to be the cause of what's happening on my side. Thank you!
