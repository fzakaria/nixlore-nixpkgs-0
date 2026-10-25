From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Window is empty
Date: Sun, 25 Oct 2026 20:41:49 +0000
Message-ID: <578970.c6402983603@nixpkgs.nixlore.dev>
In-Reply-To: <578970@nixpkgs.nixlore.dev>
References: <578970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578970#issuecomment-6402983603
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on GNOME as well, cannot reproduce. I've got an Intel GPU. I also do not get those warnings when starting.

Correct me if I'm wrong, but I think one of the newer kernel updates had a regression for AMD GPUs. If I'm right, can you try reverting to an older kernel (set `boot.kernelPackages`) and repeat your attempt to run Obsidian?
