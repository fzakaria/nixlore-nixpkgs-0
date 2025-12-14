From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: remove all-packages.nix overrides of packages defined in by-name (H)
Date: Sun, 14 Dec 2025 17:13:35 +0000
Message-ID: <469776.c3651693291@nixpkgs.nixlore.dev>
In-Reply-To: <469776@nixpkgs.nixlore.dev>
References: <469776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469776#issuecomment-3651693291
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a compromise for these packages, what about something like this?
```nix
let stdenv = gcc15Stdenv;
in
stdenv.mkDerivation
```
this works nicely imo, since it still kind of leaves a signal that the stdenv might need to be adjusted over time
