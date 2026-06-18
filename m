From: "cfgrw" <cfgrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenetwork-filesharing: fix recognizing smbd service
Date: Thu, 18 Jun 2026 08:50:31 +0000
Message-ID: <532772.c4739858860@nixpkgs.nixlore.dev>
In-Reply-To: <532772@nixpkgs.nixlore.dev>
References: <532772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532772#issuecomment-4739858860
X-GitHub-Login: cfgrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The thing I don't get is why our service name is different from the expected one. Is it an upstream Samba change? Are we renaming it? I'd rather fix whatever that is instead of adding another downstream patch here.

I think this service has always been named this way in NixOS

nixos-24.05:
https://github.com/NixOS/nixpkgs/blob/b134951a4c9f3c995fd7be05f3243f8ecd65d798/nixos/modules/services/network-filesystems/samba.nix#L239-L242

nixos-24.11: https://github.com/NixOS/nixpkgs/blob/50ab793786d9de88ee30ec4e4c24fb4236fc2674/nixos/modules/services/network-filesystems/samba.nix#L291
