From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaml-cpp: 0.8.0 -> 0.9.0
Date: Sat, 14 Feb 2026 17:25:33 +0000
Message-ID: <490173.c3902206719@nixpkgs.nixlore.dev>
In-Reply-To: <490173@nixpkgs.nixlore.dev>
References: <490173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490173#issuecomment-3902206719
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/a82ccc39b39b621151d6732718e3e250109076fa/pkgs/by-name/sp/spaghettikart/package.nix#L111-L122

0.9.0 has the CMake fix now.

https://github.com/NixOS/nixpkgs/blob/a82ccc39b39b621151d6732718e3e250109076fa/pkgs/by-name/sp/spaghettikart/package.nix#L212

This can now just use `yaml-cpp.src`, like the other CMake flags there.
