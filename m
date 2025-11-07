From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: Dashboard styles are destroyed after a server restart
Date: Fri, 07 Nov 2025 05:40:30 +0000
Message-ID: <458494.c3500833111@nixpkgs.nixlore.dev>
In-Reply-To: <458494@nixpkgs.nixlore.dev>
References: <458494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458494#issuecomment-3500833111
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another finding: I'm running this dashboard on a lxc container in Proxmox. When I reboot the whole server, the started dashboard is fine. When I reboot only the homepage container, it is destroyed. The container I use is unpreveledged.
