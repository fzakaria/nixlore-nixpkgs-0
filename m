From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesen: .desktop tries to launch /lib/mesen/Mesen instead of /bin/Mesen
Date: Sat, 09 Aug 2025 09:53:49 +0000
Message-ID: <431957.c3170557340@nixpkgs.nixlore.dev>
In-Reply-To: <431957@nixpkgs.nixlore.dev>
References: <431957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431957#issuecomment-3170557340
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird that it's a regular writable file, not a link to the store. That's because it's generated on first run rather than by nix, right?

What happens if the file is already present? ie created by nix?
You patch worked btw after deleting ~/.local/share/applications/mesen.desktop
