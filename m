From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nix-config: fix build by unsetting NIX_PATH
Date: Fri, 14 Nov 2025 16:54:27 +0000
Message-ID: <459909.c3533691172@nixpkgs.nixlore.dev>
In-Reply-To: <459909@nixpkgs.nixlore.dev>
References: <459909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459909#issuecomment-3533691172
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

late notice, but why not set Nix options with `nix.extraOptions`? that'll keep the desirable non-alphabetic order of attrs
