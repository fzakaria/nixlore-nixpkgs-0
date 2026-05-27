From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Wed, 27 May 2026 20:31:03 +0000
Message-ID: <524984.rc3313665016@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#discussion_r3313665016
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/compact-bar-indexed.nix b/pkgs/by-name/ze/zellij/plugins/rust/compact-bar-indexed.nix

Why not just build both binaries in the same derivation?

Edit: I see, because the wrapper only accepts a single wasm file. Maybe we could look into writing two wrappers for this plugin instead of two "builders"?
