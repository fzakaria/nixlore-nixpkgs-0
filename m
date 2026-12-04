From: "AureliusGemini" <AureliusGemini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kate-discord-rpc: init at 0-unstable-2026-03-18
Date: Fri, 04 Dec 2026 04:15:11 +0000
Message-ID: <596027.c7400997252@nixpkgs.nixlore.dev>
In-Reply-To: <596027@nixpkgs.nixlore.dev>
References: <596027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596027#issuecomment-7400997252
X-GitHub-Login: AureliusGemini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick question for reviewers: someone on Matrix ([_Nixpkgs / NixOS contributions_](https://matrix.to/#/#dev:nixos.org)) suggested placing this under Kate plugins, though I couldn't find a dedicated `katePlugins` / `kateExtensions` attribute set in `nixpkgs` (only `pkgs/kde/gear/kate` for core Kate).

Since `kate-discord-rpc` installs its `.so` into `lib/qt-6/plugins/kf6/ktexteditor/` and is discovered via `QT_PLUGIN_PATH`, is `pkgs/by-name/ka/kate-discord-rpc/package.nix` the right place for it, or should it be exposed under `kdePackages` / a wrapper helper as well?
