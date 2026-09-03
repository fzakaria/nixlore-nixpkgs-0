From: "ColonelThirtyTwo" <ColonelThirtyTwo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_dockerTools:_preserve_xattrs_from_buildImage_ro?= =?utf-8?q?ot-layer_and_layeredIm=E2=80=A6?=
Date: Thu, 03 Sep 2026 20:05:10 +0000
Message-ID: <463986.c5531431515@nixpkgs.nixlore.dev>
In-Reply-To: <463986@nixpkgs.nixlore.dev>
References: <463986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463986#issuecomment-5531431515
X-GitHub-Login: ColonelThirtyTwo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am interested in this - stripping xattrs is a bit of a gotcha.

`mergeImages` also uses `tar` without `--xattrs`, so it'd be handy to have a version that preserves xattrs as well.
