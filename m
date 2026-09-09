From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gavin-bc: dc symlink is created with mode 0700 on Darwin
Date: Wed, 09 Sep 2026 01:11:04 +0000
Message-ID: <555720.c5594226204@nixpkgs.nixlore.dev>
In-Reply-To: <555720@nixpkgs.nixlore.dev>
References: <555720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555720#issuecomment-5594226204
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For onlookers, this is a bit more of a nix bug https://github.com/NixOS/nix/issues/16348 on macOS (or any system with modifiable symlink mode bits). If you run into similar issues please comment there.
