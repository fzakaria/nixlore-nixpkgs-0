From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_uml{,_latest}: init
Date: Sat, 11 Apr 2026 15:41:44 +0000
Message-ID: <508618.c4229691120@nixpkgs.nixlore.dev>
In-Reply-To: <508618@nixpkgs.nixlore.dev>
References: <508618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508618#issuecomment-4229691120
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an alternative to running stock Linux with qemu allowing for Linux to run code directly on the host system.

You're probably better off using qemu-kvm + stock Linux as it supports more platforms and doesn't require a separate kernel. Especially after reading the policy on no new kernels (and no new packages without __structuredAttrs and strictDeps which pkgs.linux doesn't have), I'm ok with closing this PR.
