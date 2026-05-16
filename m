From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: allow configuration of bitness of loaded extest
Date: Sat, 16 May 2026 16:29:39 +0000
Message-ID: <520162.c4467440710@nixpkgs.nixlore.dev>
In-Reply-To: <520162@nixpkgs.nixlore.dev>
References: <520162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520162#issuecomment-4467440710
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having done a bit more research, it seems like niri _does_ have the necessary support for the remote desktop portal to function (primarily an emulated input server). Furthermore, the portal implementation I use (gnome with gtk fallback) also supports remote desktop. satellite is almost certainly the missing link here.

Whatever the case, I maintain that keeping the extest option and adding this PR's functionality is the best choice, in the interest of avoiding user config breakage and continuing to make things easy for NixOS users.

I also think it would be prudent to test steam input without extest on plasma or gnome to see if it does actually activate the portal.
