From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-wlr: Depends on one of [wmenu, wofi, rofi, bemenu]
Date: Tue, 16 Dec 2025 20:10:00 +0000
Message-ID: <471244.c3662195382@nixpkgs.nixlore.dev>
In-Reply-To: <471244@nixpkgs.nixlore.dev>
References: <471244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471244#issuecomment-3662195382
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not practical for us to ship a default file chooser application

Yeah, that makes sense. Like which one would we even choose...?

> We could perhaps handle this by introducing a NixOS module that lets the user select a particular app, then automatically wrapping the portal derivation

I wouldn't be opposed to this, ~~maybe like `programs.obs-studio.dmenu.package`~~

Edit: that makes no sense as it's xdg-desktop-portal-wlr which launches dmenu

so `xdg.portal.wlr.dmenu.package` maybe?
