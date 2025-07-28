From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: silently fails to launch, possibly related to audio/pipewire
Date: Mon, 28 Jul 2025 16:34:19 +0000
Message-ID: <428434.c3128067552@nixpkgs.nixlore.dev>
In-Reply-To: <428434@nixpkgs.nixlore.dev>
References: <428434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428434#issuecomment-3128067552
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran through the commits and
`rm -r ~/.zoom; NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:nixos/nixpkgs/5fbda4f2fc2e23b3d65d569f0499b1fb437dac47#zoom-us#zoom-us` is the first to fail to start for me

https://github.com/NixOS/nixpkgs/commit/5fbda4f2fc2e23b3d65d569f0499b1fb437dac47
