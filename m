From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xray: switch to use v2ray-rules-dat
Date: Sat, 27 Jun 2026 03:35:28 +0000
Message-ID: <531601.c4815058965@nixpkgs.nixlore.dev>
In-Reply-To: <531601@nixpkgs.nixlore.dev>
References: <531601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531601#issuecomment-4815058965
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we remove the other packages now?

No—V2Ray still uses them.

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/v2/v2ray/package.nix#L9

https://github.com/v2fly/v2ray-core/blob/c1523c4578f8aacc4cc232d1eac9c54b0341ad38/.github/workflows/release.yml#L170
