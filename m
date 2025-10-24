From: "torgeirsh" <torgeirsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: buildLayeredImage fails due to missing $stdenv
Date: Fri, 24 Oct 2025 13:25:39 +0000
Message-ID: <455236.c3443153322@nixpkgs.nixlore.dev>
In-Reply-To: <455236@nixpkgs.nixlore.dev>
References: <455236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455236#issuecomment-3443153322
X-GitHub-Login: torgeirsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like angle brackets disappeared in the rendered text. Using square brackets instead:
$ nix-build -E '(import [nixos-unstable] {}).dockerTools.buildLayeredImage { name="test"; }'
$ nix-instantiate --eval '[nixos-unstable]' -A lib.version
