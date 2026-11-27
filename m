From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matio: 1.5.30 -> 1.6.0
Date: Fri, 27 Nov 2026 20:07:42 +0000
Message-ID: <593969.c7227201273@nixpkgs.nixlore.dev>
In-Reply-To: <593969@nixpkgs.nixlore.dev>
References: <593969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593969#issuecomment-7227201273
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mathematica{,-webdoc,-webdoc-cuda,-cuda}` packages fail due to `requireFile`, `rayforge` is already failing on master https://hydra.nixos.org/build/354862397

Nothing fails due to this PR, and now we run the whole test suite. Due to rebuild count it probably should go into staging, please let me know and I will change.
