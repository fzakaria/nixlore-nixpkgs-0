From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] treewide: move python packages I maintain to finalAttrs
Date: Sat, 17 Jan 2026 09:01:46 +0000
Message-ID: <476981.c3762925827@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981#issuecomment-3762925827
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused minor eval failure in `python3Packages.raylib-python-cffi.tests` attribute on `master`. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/480960
