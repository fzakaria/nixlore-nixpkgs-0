From: "NamitBhutani" <NamitBhutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp: warp-taskbar not working (cannot open display)
Date: Mon, 18 Aug 2025 15:59:06 +0000
Message-ID: <429481.c3197511321@nixpkgs.nixlore.dev>
In-Reply-To: <429481@nixpkgs.nixlore.dev>
References: <429481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429481#issuecomment-3197511321
X-GitHub-Login: NamitBhutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NamitBhutani are you using X11?

Nope, just fixed the issue, I mseed up by systemd config by mistake while tinkering, fixing it made warp-taskbar work again 😅 
EDIT: It's still broken, it autostarts on nixos-rebuild, but doesn't on boot. @marcusramberg Any reasons why this could be happening?
