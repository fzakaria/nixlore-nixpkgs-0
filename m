From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pelican-panel: 1.0.0-rc.2 -> 1.0.0-rc.3
Date: Sat, 14 Nov 2026 22:13:28 +0000
Message-ID: <588283.c6885010672@nixpkgs.nixlore.dev>
In-Reply-To: <588283@nixpkgs.nixlore.dev>
References: <588283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588283#issuecomment-6885010672
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  EDIT: Plugins seem to work fine, don't know why @oskardotglobal sad its not supported. Maybe you can explain

From my testing previously they have been very hit or miss, if you try to install any plugins that require extra composer packages they fail to install for instance, installing plugins requires a specific sequence of reloading services, and also maybe break upgrades and/or the panel itself sometimes, I'm not sure, I've been intending to do more testing to figure out what's possible for us to do with that. I have not tested with the rc.3 version yet though, so I would like to check on that.
