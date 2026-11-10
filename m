From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appstream: 1.1.3 -> 1.2.3
Date: Tue, 10 Nov 2026 02:00:54 +0000
Message-ID: <560255.c6756815642@nixpkgs.nixlore.dev>
In-Reply-To: <560255@nixpkgs.nixlore.dev>
References: <560255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560255#issuecomment-6756815642
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i appreciate the testing, thanks

- gnome-software: looks like the gnome-software breakage is some accidental api breakage in upstream appstream: https://gitlab.gnome.org/GNOME/gnome-software/-/work_items/3049 / https://github.com/ximion/appstream/commit/6f765d026776de7e179b86f10cfe33d2483b436c. maybe we should fetch this patch? or wait for a new release?
- xdg-desktop-portal: can't reproduce, looks fine here.
- dnf5: preexisting, https://hydra.nixos.org/build/352870358
- flare-signal: preexisting, https://hydra.nixos.org/build/352367529
- fotema: preexisting, https://hydra.nixos.org/build/352368346
- mmex: looks like a genuine regression, but honestly very confused what's going on here
- quiver-launcher-unwrapped: can't reproduce, looks fine here.
- tsukimi: preexisting, https://github.com/NixOS/nixpkgs/issues/585083

will investigate each of these regressions in more detail in a little bit.
