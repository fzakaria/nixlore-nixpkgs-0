From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ente-auth: broken?
Date: Thu, 06 Nov 2025 08:38:22 +0000
Message-ID: <459076.c3495880449@nixpkgs.nixlore.dev>
In-Reply-To: <459076@nixpkgs.nixlore.dev>
References: <459076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459076#issuecomment-3495880449
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your version string says '4.4.4+448', but the current version in unstable is '4.4.8+449'

Edit: the environment is Qtile X11, but it's not an X-related issue (tested on KDE here). It looks like your system is missing a keyring, as suggested by the error description. Can you set `services.gnome.gnome-keyring.enable = true;` in your system config and see if that fixes it?
