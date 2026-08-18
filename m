From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ceph: 20.2.2 -> 20.2.3
Date: Tue, 18 Aug 2026 14:15:47 +0000
Message-ID: <553832.c5329451078@nixpkgs.nixlore.dev>
In-Reply-To: <553832@nixpkgs.nixlore.dev>
References: <553832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553832#issuecomment-5329451078
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benaryorg I'm thinking perhaps something that builds an old Ceph cluster in a VM from a nixpkgs commit, and then upgrades it to the current tree, perhaps doing the switch with `nix-copy-closure` and `switch-to-configuration`.
