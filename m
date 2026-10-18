From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: migrate to `pkgs/by-name`
Date: Sun, 18 Oct 2026 20:30:46 +0000
Message-ID: <575712.c6254788435@nixpkgs.nixlore.dev>
In-Reply-To: <575712@nixpkgs.nixlore.dev>
References: <575712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575712#issuecomment-6254788435
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are stale references that should be resolved:

- https://github.com/NixOS/nixpkgs/blob/382b66491bebbdf1bbefd0ce9538b13782cf94e4/pkgs/README.md#L132 Should be `pkgs/by-name/ap/apacheHttpd_2_4/package.nix`
- https://github.com/NixOS/nixpkgs/blob/382b66491bebbdf1bbefd0ce9538b13782cf94e4/pkgs/os-specific/linux/systemd/README.md#L61 That file is now `pkgs/by-name/li/libsysprof-capture/package.nix`.
- https://github.com/NixOS/nixpkgs/blob/382b66491bebbdf1bbefd0ce9538b13782cf94e4/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh#L5 It is now `pkgs/by-name/ru/rust-bindgen/wrapper.sh`.
- https://github.com/NixOS/nixpkgs/blob/382b66491bebbdf1bbefd0ce9538b13782cf94e4/pkgs/by-name/gn/gnome-session/package.nix#L29 That file is now `pkgs/by-name/gn/gnome-session-ctl/package.nix`.
- https://github.com/NixOS/nixpkgs/blob/382b66491bebbdf1bbefd0ce9538b13782cf94e4/pkgs/by-name/ng/ngtcp2-gnutls/package.nix#L62 This now refers to `pkgs/by-name/ng/ngtcp2/package.nix`

Assisted-by: Claude Code <Opus 5.5>
