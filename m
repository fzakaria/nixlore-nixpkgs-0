From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: register gnome packages for dbus
Date: Thu, 26 Nov 2026 13:03:51 +0000
Message-ID: <585391.c7192824331@nixpkgs.nixlore.dev>
In-Reply-To: <585391@nixpkgs.nixlore.dev>
References: <585391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585391#issuecomment-7192824331
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's mainly about maintenance. It costs nothing to add those packages to `dbus.packages`, since they simply won't contribute to the `buildEnv` result. But doing it this way means that we don't have to ask ourselves the question for every package whether it does add dbus system services or policies, and if they get added to an existing package upstream, then we automatically get them in nixos too.

Does that make sense?
