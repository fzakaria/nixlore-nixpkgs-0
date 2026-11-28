From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicq: 1.9.7.3 -> 1.9.9.0
Date: Sat, 28 Nov 2026 09:50:15 +0000
Message-ID: <572437.c7237498780@nixpkgs.nixlore.dev>
In-Reply-To: <572437@nixpkgs.nixlore.dev>
References: <572437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572437#issuecomment-7237498780
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have very limited wayland knowledge but the protocol explicitly states that "The client must acknowledge it and is then allowed to attach a buffer to map the surface."
https://docs.rs/wayland-protocols/latest/wayland_protocols/xdg/shell/server/xdg_surface/index.html

I would propose waiting for 26.11 and then also trying it on hyprland before reporting anything
