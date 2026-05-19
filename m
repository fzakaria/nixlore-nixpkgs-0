From: "ironman820" <ironman820@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth: broken by unrelated commit
Date: Tue, 19 May 2026 15:03:55 +0000
Message-ID: <521528.c4489105489@nixpkgs.nixlore.dev>
In-Reply-To: <521528@nixpkgs.nixlore.dev>
References: <521528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521528#issuecomment-4489105489
X-GitHub-Login: ironman820
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging through the kernel commits, the fix isn't in the commit tree that I am seeing for 6.18.32. It will probably be in kernel 6.18.33 or 6.18.34 in the next couple weeks and the nix maintainers are pretty quick to pull the latest kernel into master, so probably early June before we see it in unstable.

For reference, this is the fix commit in bluetooth master that needs to be pulled into linux/stable:
https://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth.git/commit/?id=e3ac0d9f1a205f33a43fba3b79ef74d2f604c78b
