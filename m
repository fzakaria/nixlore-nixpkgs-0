From: "benjamindoron" <benjamindoron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] vmware-workstation: 17.6.4 -> 25H2u1
Date: Wed, 11 Mar 2026 16:16:11 +0000
Message-ID: <498548.c4040387068@nixpkgs.nixlore.dev>
In-Reply-To: <498548@nixpkgs.nixlore.dev>
References: <498548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498548#issuecomment-4040387068
X-GitHub-Login: benjamindoron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the kernel module is in `pkgs/os-specific/`, not `pkgs/by-name`. I'd say that this should be an exception, or that I don't understand why os-specific is restricted: vmware-workstation needs it, they go together, but maybe the bot just can't merge the PR. Is there a procedure for back-porting changes that the bot can't do? Perhaps waiting for or adding someone with commit access to commit it manually?
