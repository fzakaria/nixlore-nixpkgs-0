From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: buildLayeredImage fails due to missing $stdenv
Date: Mon, 01 Dec 2025 15:50:17 +0000
Message-ID: <455236.c3597316781@nixpkgs.nixlore.dev>
In-Reply-To: <455236@nixpkgs.nixlore.dev>
References: <455236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455236#issuecomment-3597316781
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be an incompatibility in the combination of the current nix daemon version, nix client version, and nixpkgs. In my particular situation I worked around the issue by building as root (thus bypassing the daemon) based on a suggestion by @roberth .
