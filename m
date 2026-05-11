From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: init at 0.16.0
Date: Mon, 11 May 2026 19:41:09 +0000
Message-ID: <517626.c4424309642@nixpkgs.nixlore.dev>
In-Reply-To: <517626@nixpkgs.nixlore.dev>
References: <517626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517626#issuecomment-4424309642
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now packaging with a source build using bun, following the same two-derivation FOD node_modules pattern established by packages like [filen-cli](https://github.com/NixOS/nixpkgs/blob/85676b222a7a18e2ee1e64a2a916201abe2b8889/pkgs/by-name/fi/filen-cli/package.nix), [opencode](https://github.com/NixOS/nixpkgs/blob/85676b222a7a18e2ee1e64a2a916201abe2b8889/pkgs/by-name/op/opencode/package.nix#L54), and [t3code](https://github.com/NixOS/nixpkgs/blob/85676b222a7a18e2ee1e64a2a916201abe2b8889/pkgs/by-name/t3/t3code/package.nix).
