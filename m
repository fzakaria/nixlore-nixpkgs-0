From: "m0gg" <m0gg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: restarting/stopping libvirtd triggers `libvirt-guests.sh stop`
Date: Thu, 29 Jan 2026 21:27:41 +0000
Message-ID: <485136.c3820452178@nixpkgs.nixlore.dev>
In-Reply-To: <485136@nixpkgs.nixlore.dev>
References: <485136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485136#issuecomment-3820452178
X-GitHub-Login: m0gg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have to correct myself. We need to just drop the `Requires=` dependency of `libvirt-guests.service` to not cause domains to be stopped and keep the order of shutdown intact.
