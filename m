From: "grobo-chan" <grobo-chan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Tue, 25 Aug 2026 03:31:01 +0000
Message-ID: <501336.c5404698774@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-5404698774
X-GitHub-Login: grobo-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You also need to persiste ´/var/lib/systemd´ and ´/var/lib/libvirt´

@sjau `/var/lib/libvirt` was already persisted. persisting `/var/lib/systemd` (or just the `/var/lib/systemd/credential.secret` file) didn't seem to help @.@;
