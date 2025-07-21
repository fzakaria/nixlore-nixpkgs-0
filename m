From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depmod: add override option
Date: Mon, 21 Jul 2025 14:12:32 +0000
Message-ID: <426290.c3096961678@nixpkgs.nixlore.dev>
In-Reply-To: <426290@nixpkgs.nixlore.dev>
References: <426290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426290#issuecomment-3096961678
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scenario:
- A kernel module (e.g., vboxguest) is build with the kernel
- Goal: The kernel module should be overridden with a 3rd party module that is build outside of the kernel derivation. In addition to the vboxguest module, the store path of the 3rd party module contains even more kernel modules.

How could `hiPrio` be used to override only the vboxguest module, even if more kernel modules are next to the vboxguest module in the 3rd party package? What if the 3rd party kernel module resides in a different folder than the one shipped with the kernel?
