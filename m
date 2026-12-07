From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pycookiecheat: add optional dependencies
Date: Mon, 07 Dec 2026 09:26:50 +0000
Message-ID: <459709.c7477618335@nixpkgs.nixlore.dev>
In-Reply-To: <459709@nixpkgs.nixlore.dev>
References: <459709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459709#issuecomment-7477618335
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry this has taken me a year to get to.
> 
> Added to master in the commit above. I went with:
> 
> ```
> gnome-keyring = [
>     "pygobject==3.*"
> ]
> kwallet = [
>     "dbus-python==1.*"
> ]
> ```
> 
> Does this seem like it would suit your use case? (No worries if this has long fallen off your radar.)

That is good. If you publish a new release, I would update the package and add these dependencies in nixpkgs.
