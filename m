From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Wed, 27 May 2026 21:45:08 +0000
Message-ID: <524984.rc3314017566@nixpkgs.nixlore.dev>
In-Reply-To: <524984.rc3313665016@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev> <524984.rc3313665016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#discussion_r3314017566
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/compact-bar-indexed.nix b/pkgs/by-name/ze/zellij/plugins/rust/compact-bar-indexed.nix

I tried to just add an attribute to passthru that points to the correct wasm file. But other than the wasm file, I also need to override `pname`, which causes a rebuild (that we are trying to avoid)
