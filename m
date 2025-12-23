From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add enableRecommendedAlgorithms option
Date: Tue, 23 Dec 2025 22:34:37 +0000
Message-ID: <471330.c3688135831@nixpkgs.nixlore.dev>
In-Reply-To: <471330@nixpkgs.nixlore.dev>
References: <471330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471330#issuecomment-3688135831
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like ofborg was able to reproduce that error.

From master, `openssh.tests` look fine:

/nix/store/pvkmspjxhwn7hq2digi1nnlahw9gj8pj-vm-test-run-borgbackup
/nix/store/smgkx62ixbqvlci0plak4b1nz8znfkbf-vm-test-run-initrd-network-ssh
/nix/store/5lq0cc38d3hsmhcan466wr6lbmpk0r66-vm-test-run-openssh
/nix/store/8a6lb8dl6dkhcpl5a99hriy106pygrdl-openssh-test-10.2p1

@tomfitzhenry  Maybe try rebasing?

Edit: applied this as a patch against master, something in this commit appears to be causing it.
