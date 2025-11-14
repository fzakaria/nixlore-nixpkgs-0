From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system-path: files from propagated outputs, like `terminfo`, are superceded by their namesakes from `corePackages`
Date: Fri, 14 Nov 2025 04:57:20 +0000
Message-ID: <461348.c3530835353@nixpkgs.nixlore.dev>
In-Reply-To: <461348@nixpkgs.nixlore.dev>
References: <461348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461348#issuecomment-3530835353
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> having the terminal without its own terminfo

they're not technically without their terminfos -- those are propagated: https://github.com/NixOS/nixpkgs/blob/7a81b4060c5e98733feafa353e247439431b4e41/pkgs/by-name/al/alacritty/package.nix#L134-L135 and https://github.com/NixOS/nixpkgs/blob/7a81b4060c5e98733feafa353e247439431b4e41/pkgs/by-name/st/st/package.nix#L65-L66

the propagation itself is iffy
