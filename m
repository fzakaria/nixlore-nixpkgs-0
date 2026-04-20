From: "th3voic3" <th3voic3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Mon, 20 Apr 2026 10:14:33 +0000
Message-ID: <501336.c4279775790@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-4279775790
X-GitHub-Login: th3voic3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution outlined here (deleting /var/lib/libvirt/secrets/secrets-encryption-key and restarting libvirtd) works for me too, but in my case the problem returns on each reboot.
