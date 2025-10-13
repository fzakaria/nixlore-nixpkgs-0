From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pytest: don't wrap binaries"
Date: Mon, 13 Oct 2025 00:53:25 +0000
Message-ID: <451506.c3395555826@nixpkgs.nixlore.dev>
In-Reply-To: <451506@nixpkgs.nixlore.dev>
References: <451506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451506#issuecomment-3395555826
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix build nixpkgs#pkgsStatic.python3Packages.pytest
error: output '/nix/store/vc2y0r05lagq9y9wh26fqa9i3wvhd8kb-python3.13-pytest-8.4.1-x86_64-unknown-linux-musl' is not allowed to refer to the following paths:
         /nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7
```
I think at least shebang should use targetPlatform's python.
