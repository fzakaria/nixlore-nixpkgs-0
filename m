From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: fix xdg-open
Date: Thu, 05 Mar 2026 20:40:56 +0000
Message-ID: <496711.c4007651114@nixpkgs.nixlore.dev>
In-Reply-To: <496711@nixpkgs.nixlore.dev>
References: <496711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496711#issuecomment-4007651114
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *thiiiink* xdg-utils is coming from `services.graphical-desktop.enable` [here](https://github.com/NixOS/nixpkgs/blob/076db1206ab7e405f0fc9671371ec793236f5702/nixos/modules/services/misc/graphical-desktop.nix#L38) which is interesting. (should it even be doing that? i have no idea. anyway yeah) `nativeBuildInputs` xdg-utils is needed for the install script, so really it looks like we should just wrap PATH just in case. 
I think this is ready then.
