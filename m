From: "Charlie-83" <Charlie-83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: Add missing session .desktop file
Date: Fri, 27 Mar 2026 14:49:52 +0000
Message-ID: <504100.c4143164681@nixpkgs.nixlore.dev>
In-Reply-To: <504100@nixpkgs.nixlore.dev>
References: <504100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504100#issuecomment-4143164681
X-GitHub-Login: Charlie-83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We actively decided not to install this, instead deferring to window managers to provide. Is there a reason you need river's desktop file?

Sorry, I couldn't find any discussion about this.

Having a quick look at a random selection of river window manager repos, I couldn't find any which actually provide desktop files. I am also not aware of any river window manager currently in nixpkgs.

It seems like the current way to use river is to use this package + build the window manager yourself + put the call to the window manager in `~/.config/river/init`. Including the river desktop file as in this PR then just works, otherwise you have to go and write your own.

I can see your point though: if, in the future, the window manager you want is in nixpkgs, it will be slightly annoying if you end up with a `river` session and a `<your-window-manager>` session because the window manager pkg provides it's own desktop file.
