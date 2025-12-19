From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: sunshine cannot launch any app
Date: Fri, 19 Dec 2025 22:42:55 +0000
Message-ID: <463989.c3676913169@nixpkgs.nixlore.dev>
In-Reply-To: <463989@nixpkgs.nixlore.dev>
References: <463989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463989#issuecomment-3676913169
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can say [this formulation](https://github.com/devusb/nix-config/blob/d64295b022c7b67030093a6014f126fcce802c70/hosts/tomservo/default.nix#L91) has been working for me for desktop mode + using application variants to change resolution since I started using the module. I _think_ I tried big picture mode once and never got it to work, figured it was a NixOS eccentricity but never had the drive to figure out why. 

As for the config not being in `ExecStart`, it should be there as long as you have one setting that isn't `port` in `cfg.settings` or the `applications.apps` list isn't empty. If you want to share your `service.sunshine` section can see if that looks right.
