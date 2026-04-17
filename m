From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Fri, 17 Apr 2026 18:26:51 +0000
Message-ID: <510962.c4270367223@nixpkgs.nixlore.dev>
In-Reply-To: <510962@nixpkgs.nixlore.dev>
References: <510962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510962#issuecomment-4270367223
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you are using the `pkgs.linuxPackages_latest` kernel. Did you set your nvidia package to match that `hardware.nvidia.package = linuxPackages_latest.nvidiaPackages.stable.open;`?

I'm unable to reproduce this by building `linuxPackages_latest.nvidiaPackages.stable.open` on it's own.
