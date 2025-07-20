From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lshw: move GUI override out of top level attributes
Date: Sun, 20 Jul 2025 16:06:35 +0000
Message-ID: <426944.r3036085041@nixpkgs.nixlore.dev>
In-Reply-To: <426944@nixpkgs.nixlore.dev>
References: <426944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426944#pullrequestreview-3036085041
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Using `all-packages` for the case of `lshw-gui` is one of the valid reasons for it. Moving it to `package.nix` seems pointless IMHO.

The other changes are fine though.
