From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.parse: Default glibc ppc64 to ELFv1 ABI
Date: Sun, 26 Oct 2025 09:55:08 +0000
Message-ID: <451088.c3448301981@nixpkgs.nixlore.dev>
In-Reply-To: <451088@nixpkgs.nixlore.dev>
References: <451088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451088#issuecomment-3448301981
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I _hope_ this doesn't hinder your work in any way. You should still be able to specify glibc ELFv2 via `powerpc64-unknown-linux-gnuabielfv2` or the `ppc64-elfv2` example.

Nah, you don't have anything to worry about, I've specified the system in the attribute set format, so everything fixed, from the elfv2 ABI, along with the CPU and kernel options
