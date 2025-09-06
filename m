From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gemini-cli_0.2.2_=E2=86=920.3.4?=
Date: Sat, 06 Sep 2025 21:42:57 +0000
Message-ID: <440772.c3263237525@nixpkgs.nixlore.dev>
In-Reply-To: <440772@nixpkgs.nixlore.dev>
References: <440772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440772#issuecomment-3263237525
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package is too old and a minor version behind :)

This happened in a day

They added packages downloading to postinstall script which fails due to offline build in nix. Probably we need to patch this to remove all network related stuff.

Added later: it's a part of lvce editor's ripgrep package
And later: probably [this commit](https://github.com/lvce-editor/ripgrep/commit/9ce622cbaa82b15b5b73b6b3be4aea6a4a657608) broke it. Probably either waiting for a fix upstream or pin previous version until fixed.

They now require ripgrep and abovementioned npm package tries to download it after installation.
