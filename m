From: "vnghia" <vnghia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Wed, 08 Jul 2026 09:32:41 +0000
Message-ID: <501336.c4913400490@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-4913400490
X-GitHub-Login: vnghia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, I do persist the `/etc/machine-id` and I still get the issue but I persist using the impermanence module mechanism instead of the symlinking `environment.etc.machine-id`.
