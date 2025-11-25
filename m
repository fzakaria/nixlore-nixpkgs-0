From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.aggdraw
Date: Tue, 25 Nov 2025 22:16:36 +0000
Message-ID: <464244.c3577819369@nixpkgs.nixlore.dev>
In-Reply-To: <464244@nixpkgs.nixlore.dev>
References: <464244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464244#issuecomment-3577819369
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got hit by this too due to [hydrus](https://github.com/NixOS/nixpkgs/blob/5ae3b07d8d6527c42f17c876e404993199144b6a/pkgs/by-name/hy/hydrus/package.nix#L71) intransitively depending on it (via `psd-tools`).
