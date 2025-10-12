From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/input-method: add missing librsvg for fcitx5
Date: Sun, 12 Oct 2025 10:09:26 +0000
Message-ID: <451267.c3394124721@nixpkgs.nixlore.dev>
In-Reply-To: <451267@nixpkgs.nixlore.dev>
References: <451267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451267#issuecomment-3394124721
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vonfry I didn't realize the PR exists lol.

The thing is, the only places `programs.gdk-pixbuf.modulePackages` are used is adding `librsvg` in XFCE and Plasma6 modules.

If the main concern in #428697 is bloating an input method with a bunch of image format libs, then we should put this option in a more notable place with more documentation pointing to it.
