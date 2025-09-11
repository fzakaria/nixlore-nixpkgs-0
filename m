From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.fzf-lua
Date: Thu, 11 Sep 2025 07:23:13 +0000
Message-ID: <437688.c3278819569@nixpkgs.nixlore.dev>
In-Reply-To: <437688@nixpkgs.nixlore.dev>
References: <437688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437688#issuecomment-3278819569
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am once again running into this build failure.

the cpu is not emulated for the most part in a VM, as such it’s not going to behave meaningfully different from the actual baremetal cpu. and it does  work on some vms as shown above

but indeed it does run on an arm cortex a72. which i would prefer not to use as a build system because it’s slower and uses an sd card as storage
