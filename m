From: "Panzhunter" <Panzhunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: missing icon fix gnome wayland.nix
Date: Sat, 26 Sep 2026 01:42:48 +0000
Message-ID: <566693.c5842060091@nixpkgs.nixlore.dev>
In-Reply-To: <566693@nixpkgs.nixlore.dev>
References: <566693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566693#issuecomment-5842060091
X-GitHub-Login: Panzhunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting, I would have thought this had already been fixed by #526838. I'll try it out later

From what I understand their fix was for x11 and this fix is for wayland. X11 does window matching based on StartupWMClass and wayland needs the name to be same as the app_id.
