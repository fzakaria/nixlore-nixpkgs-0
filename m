From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_wrapPython_in_nativeBuildInputs_breaks_cross-compilation_(?= =?utf-8?q?=E2=89=8851_affected_packages)?=
Date: Sun, 18 Jan 2026 23:25:12 +0000
Message-ID: <480392.c3765869520@nixpkgs.nixlore.dev>
In-Reply-To: <480392@nixpkgs.nixlore.dev>
References: <480392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480392#issuecomment-3765869520
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Which seems a bit more accurate then using `python3.pkgs`? What would you recommend?
> 
> What I did in that commit is better as it is explicit rather than relying on nested sets not being spliced.

OK. They evaluated under cross building to the same derivation, but I modified #480390 to use `pkgsHostTarget`.
