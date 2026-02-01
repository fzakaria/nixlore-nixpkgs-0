From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: figma-linux: no icon
Date: Sun, 01 Feb 2026 10:28:56 +0000
Message-ID: <485825.c3830829981@nixpkgs.nixlore.dev>
In-Reply-To: <485825@nixpkgs.nixlore.dev>
References: <485825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485825#issuecomment-3830829981
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/9b7213a7887e5bddc29e1064c8da61bc684caf6e/pkgs/by-name/fi/figma-linux/package.nix#L62

The icons probably need to go in `hicolor/$size/apps`, not `hicolor/$size`.
