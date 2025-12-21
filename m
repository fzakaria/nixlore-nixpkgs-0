From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add options to configure stage 1 and stage 2 boot greetings
Date: Sun, 21 Dec 2025 13:54:07 +0000
Message-ID: <464685.c3678814875@nixpkgs.nixlore.dev>
In-Reply-To: <464685@nixpkgs.nixlore.dev>
References: <464685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464685#issuecomment-3678814875
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retargeted to `nixos-staging`.

Also note that none of these messages will get printed when using systemd-initrd (which will hopefully become the default soon), and most of this code will probably be removed at some point. So while bug fixes to the scripted initrd are still very relevant, I don't think you'll find many reviewers for bigger changes to the scripted initrd. I'm saying this to set the correct expectations in case you were considering to work on other parts of the initrd code. Most active development has shifted to systemd-initrd.

That being said, this change is very simple and I don't see a reason to block this PR.
