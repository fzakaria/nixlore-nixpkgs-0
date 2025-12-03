From: "torgeirsh" <torgeirsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: buildLayeredImage fails due to missing $stdenv
Date: Wed, 03 Dec 2025 11:11:40 +0000
Message-ID: <455236.c3606343249@nixpkgs.nixlore.dev>
In-Reply-To: <455236@nixpkgs.nixlore.dev>
References: <455236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455236#issuecomment-3606343249
X-GitHub-Login: torgeirsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be an incompatibility in the combination of the current nix daemon version, nix client version, and nixpkgs.

At least on my system, the daemon _is_ the client.

> In my particular situation I worked around the issue by building as root

I can confirm that it works for me locally, but unfortunately it's not an option for building on CI.
