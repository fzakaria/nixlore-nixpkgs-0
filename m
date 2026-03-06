From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mdbook-linkcheck2: init at 0.12.0
Date: Fri, 06 Mar 2026 22:08:14 +0000
Message-ID: <491741.c4014423216@nixpkgs.nixlore.dev>
In-Reply-To: <491741@nixpkgs.nixlore.dev>
References: <491741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491741#issuecomment-4014423216
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built all 5 failing packages against upstream/master and they all fail there too, so these are pre-existing issues unrelated to this PR:

- **`lua55Packages.luarocks-nix`** — Lua 5.5 interpreter not found during configure
- **`nodePackages.node2nix`** and **`nodePackages_latest.node2nix`** — `npm: command not found`
- **`python314Packages.nixpkgs-updaters-library`** (and `.dist`) — dependency `python3.14-inject-5.3.0` fails due to asyncio event loop changes in Python 3.14

Nothing to worry about here.
