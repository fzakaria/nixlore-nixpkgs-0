From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf & patchelf: add options to generate relative RPATHs ($ORIGIN)
Date: Wed, 02 Sep 2026 13:40:54 +0000
Message-ID: <534339.c5510470683@nixpkgs.nixlore.dev>
In-Reply-To: <534339@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339#issuecomment-5510470683
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: `/run/opengl-driver/lib` -> could we not also encode this with `$ORIGIN/..../run/opengl-driver/lib` etc?
Where each Nix store would/can have  a symlink `/nix/store/run --> /run` (root owned etc) which can point somewhere else. So even these libraries can be relocatable?
