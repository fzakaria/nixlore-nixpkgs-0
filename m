From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wl-clipboard: fails to build on aarch64-darwin
Date: Sun, 28 Jun 2026 21:54:14 +0000
Message-ID: <536453.c4827508951@nixpkgs.nixlore.dev>
In-Reply-To: <536453@nixpkgs.nixlore.dev>
References: <536453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536453#issuecomment-4827508951
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it proves truly necessary, we can set `meta.platforms = lib.subtractLists lib.platforms.darwin lib.platforms.unix;` for the package.
