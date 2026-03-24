From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgs/by-name/co*: use installFonts hook
Date: Tue, 24 Mar 2026 04:20:44 +0000
Message-ID: <502765.rc2978896927@nixpkgs.nixlore.dev>
In-Reply-To: <502765.patch.bf36859642a3@nixpkgs.nixlore.dev>
References: <502765@nixpkgs.nixlore.dev> <502765.patch.bf36859642a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502765#discussion_r2978896927
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cozette/package.nix b/pkgs/by-name/co/cozette/package.nix

Add `output` attribute with `"out"` and `"webfont"`.
