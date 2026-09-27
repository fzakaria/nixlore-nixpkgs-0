From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: missing icon fix gnome wayland.nix
Date: Sun, 27 Sep 2026 18:17:01 +0000
Message-ID: <566693.c5858479695@nixpkgs.nixlore.dev>
In-Reply-To: <566693@nixpkgs.nixlore.dev>
References: <566693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566693#issuecomment-5858479695
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused about what broke what here: that linked commit changes StartupWMClass (not app_id, apparently) from "@joplin/app-desktop" to "appimagekit-joplin", but it's not yet in the version of joplin-desktop currently in nixpkgs anyway.

Maybe this change is actually what made the app_id change: https://github.com/laurent22/joplin/commit/7990ec79db04f3c6e0f0479e4f73f0600cbb351d#diff-db409dacbda0a1ee42af0360204bd69196b8b274463531dd2bb7299e9aa3c064R31

And maybe with the update to v3.7.21, StartupWMClass will also have to be changed accordingly.
