From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 150.0.1-1 -> 150.0.2-1
Date: Thu, 14 May 2026 22:26:45 +0000
Message-ID: <518061.c4455229519@nixpkgs.nixlore.dev>
In-Reply-To: <518061@nixpkgs.nixlore.dev>
References: <518061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518061#issuecomment-4455229519
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Seems like this file isn't even included in the non bin version

All options contained in it are already enabled by default / don't change anything so including it isn't really necessary. The other files are loaded manually with the Firefox wrapper. I've still drafted #520224 but it isn't really necessary right now.

https://github.com/NixOS/nixpkgs/blob/437cb6e193313275d27e624eee6202991d5b913a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix#L58-L60

https://github.com/NixOS/nixpkgs/blob/fd576633e401376f97353e70f62e323cb000a09b/pkgs/top-level/all-packages.nix#L9294-L9297
