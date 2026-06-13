From: "tom-ricci" <tom-ricci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.idea: dialogs do not display properly
Date: Sat, 13 Jun 2026 15:10:28 +0000
Message-ID: <531200.c4698904053@nixpkgs.nixlore.dev>
In-Reply-To: <531200@nixpkgs.nixlore.dev>
References: <531200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531200#issuecomment-4698904053
X-GitHub-Login: tom-ricci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My window manager has been Wayland since before the update. I've also been running IDEA 2026.1 for a few months, so `-Dawt.toolkit.name=WLToolkit` has been set by default (I also checked that manually setting it doesn't change the behavior, I still have the problems). 

Also, I tried forcing IDEA to run in XWayland with `-Dawt.toolkit.name=XToolkit`, and the positioning and flashing issues were gone. I'll probably just use this for now, but Jetbrains is going to drop XWayland support eventually.
