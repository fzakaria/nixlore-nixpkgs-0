From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulnix: `ModuleNotFoundError: No module named 'zope.interface'`
Date: Tue, 28 Oct 2025 19:39:53 +0000
Message-ID: <455663.c3458188628@nixpkgs.nixlore.dev>
In-Reply-To: <455663@nixpkgs.nixlore.dev>
References: <455663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455663#issuecomment-3458188628
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command: `nix-shell -A vulnix --run "vulnix $(nix-instantiate -A processor.docker)"` where `processor.docker` is provided by https://github.com/drakon64/Amaurot/blob/31e5d083c80fab5b8950395f1ef02303e19f95cc/default.nix.

Nixpkgs is pinned to `d5faa84122bc0a1fd5d378492efce4e289f8eac1` with Lon (newer Nixpkgs commits produce the same store path for the shell). This is reproducible with GitHub Actions and macOS.
