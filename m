From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/guix: enabling guix module causes error on rebuild
Date: Mon, 23 Mar 2026 19:41:17 +0000
Message-ID: <502785.c4113238813@nixpkgs.nixlore.dev>
In-Reply-To: <502785@nixpkgs.nixlore.dev>
References: <502785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502785#issuecomment-4113238813
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this may actually be a zlib issue? the error seems to be happening in `/pkgs/development/libraries/zlib/default.nix`

adding zlib maintainers just in case: @balsoft @infinisil @pyrox0
