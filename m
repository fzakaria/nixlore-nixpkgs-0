From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: add missing dependencies
Date: Thu, 09 Oct 2025 00:09:15 +0000
Message-ID: <449426.c3383612247@nixpkgs.nixlore.dev>
In-Reply-To: <449426@nixpkgs.nixlore.dev>
References: <449426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449426#issuecomment-3383612247
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another alternative is to patch **networkmanagerapplet** by adding `NotShowIn=COSMIC` to the `nm-applet.desktop`, but I'm not fully certain how this works.

This is [what Pop_OS does](https://github.com/pop-os/network-manager-applet/).
