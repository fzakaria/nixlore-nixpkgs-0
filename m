From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSmartControl: error on launch
Date: Mon, 05 Jan 2026 23:16:34 +0000
Message-ID: <477289.c3712433364@nixpkgs.nixlore.dev>
In-Reply-To: <477289@nixpkgs.nixlore.dev>
References: <477289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477289#issuecomment-3712433364
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is also listed on line 5 as a dependency: https://github.com/NixOS/nixpkgs/blob/c9109c7b8ab78dd040889bd2c84440238715951b/pkgs/by-name/gs/gsmartcontrol/package.nix#L5 

I don't know why it is not working, unless we add `smartmontools` to `environment.systemPackages`.
