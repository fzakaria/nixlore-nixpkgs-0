From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: add missing dependencies
Date: Thu, 09 Oct 2025 08:29:07 +0000
Message-ID: <449426.c3384730874@nixpkgs.nixlore.dev>
In-Reply-To: <449426@nixpkgs.nixlore.dev>
References: <449426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449426#issuecomment-3384730874
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Another alternative is to patch **networkmanagerapplet** by adding `NotShowIn=COSMIC` to the `nm-applet.desktop`, but I'm not fully certain how this works.
> 
> This is [what Pop_OS does](https://github.com/pop-os/network-manager-applet/).

Thanks!
I've now added a small patch for **networkmanagerapplet** to simply add COSMIC to the `NotShowIn` list in the desktop file.

Tested in my own setup, seems to work as it should - the nm-applet is not started automatically anymore.

Would it be useful to have this as a configurable option under `services.desktopManager.cosmic`?
