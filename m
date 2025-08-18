From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: Fails on hardware with insecure packages (e.g., Broadcom on Macs)
Date: Mon, 18 Aug 2025 06:04:41 +0000
Message-ID: <426765.c3195245259@nixpkgs.nixlore.dev>
In-Reply-To: <426765@nixpkgs.nixlore.dev>
References: <426765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426765#issuecomment-3195245259
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean maybe [nixos-generate-config.pl](https://github.com/nullcubee/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-generate-config.pl) could be modified to have a debug case where it just adds everything regardless of present hardware, or maybe otherwise somehow grab from it a list of all the packages that it could install, and then check if those could be built? A package build failure with one of those could cause a similar case of the installer failing, and should probably be tested for as well, but I'm not sure if those would be covered elsewhere and wouldn't be an issue here.
