From: "Zhaith-Izaliel" <Zhaith-Izaliel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Thu, 23 Oct 2025 04:50:21 +0000
Message-ID: <454551.c3435073971@nixpkgs.nixlore.dev>
In-Reply-To: <454551@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#issuecomment-3435073971
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello!
> 
> I checked out the upstream repo and noticed that you've written a [much more complete module there](https://github.com/Zhaith-Izaliel/iio-niri/blob/master/nix/module.nix). I don't think it's problematic to have the current version of the module in nixpkgs, but I'm a bit curious why you wouldn't want to add the rest of the module as well?

I thought it would be problematic in nixpkgs considering the module I wrote assume Niri is setup using systemd through niri-flake. However, I just checked and in Nixpkgs Niri is setup the same way. I can update the module here to closely match what I wrote upstream if you think it is a more desirable implementation.
