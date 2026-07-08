From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Wed, 08 Jul 2026 09:47:26 +0000
Message-ID: <501336.c4913518158@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-4913518158
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my case, I do persist the `/etc/machine-id` and I still get the issue but I persist using the impermanence module mechanism instead of the symlinking `environment.etc.machine-id`.

 Does `journalctl -b` say something like "Detected first boot"? If so, `/etc/machine-id` is being persisted wrong and you should use `environment.etc.machine-id`
