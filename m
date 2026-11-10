From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/user: add socket/dbus-activated services
Date: Tue, 10 Nov 2026 07:52:12 +0000
Message-ID: <568056.c6762034930@nixpkgs.nixlore.dev>
In-Reply-To: <568056@nixpkgs.nixlore.dev>
References: <568056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568056#issuecomment-6762034930
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius was `staging-nixos` the right target branch for this PR? Looking into the docs, I think this probably should've targeted `staging`.

I think `staging-nixos` is fine, since you're not causing any packages to rebuild, this is purely a change to nixos config. The only rebuilds are the VM tests, and that's exactly what `staging-nixos` is for.

Unless this change logically depends on something that's only in `staging` right now and not yet in `master`?
