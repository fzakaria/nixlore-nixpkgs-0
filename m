From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QBZ: TLS support not available / missing gio-tls-backend
Date: Sat, 06 Jun 2026 22:04:29 +0000
Message-ID: <528935.c4640520345@nixpkgs.nixlore.dev>
In-Reply-To: <528935@nixpkgs.nixlore.dev>
References: <528935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528935#issuecomment-4640520345
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you already have a local git copy of nixpkgs, then you could add mine as another remote, check out the branch `pkgs/qbz/addwrap`, build QBZ with `nix-build -A qbz` from the nixpkgs root directory and then you can run the executable from `result/bin/qbz`.

However, cloning nixpkgs takes lots of time. You also can just download the state of that commit and load it into a temporary shell environment using `nix-shell -I nixpkgs=https://github.com/felixsinger/nixpkgs/archive/refs/heads/pkgs/qbz/addwrap.zip -p qbz`. Then you can run it from your shell as usual.
