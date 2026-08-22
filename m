From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron 41 EOL
Date: Sat, 22 Aug 2026 04:05:58 +0000
Message-ID: <555100.c5377776540@nixpkgs.nixlore.dev>
In-Reply-To: <555100@nixpkgs.nixlore.dev>
References: <555100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555100#issuecomment-5377776540
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~sharedown wraps the electron binary directly, meaning it doesn't depend on it's lockfile's internal electron version. I have explicitly set `electron = electron_43` and it runs successfully, however the pkg already uses the bare `electron` pkg which is aliased to 43 [here](https://github.com/NixOS/nixpkgs/blob/599f6fbc3e47064c6f69f09e05f0a9f96297f6a3/pkgs/top-level/all-packages.nix#L4797), so no need to update.~~
