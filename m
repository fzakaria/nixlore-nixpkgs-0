From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: gstreamer plugin for asset protocol
Date: Sun, 25 Jan 2026 14:36:24 +0000
Message-ID: <483356.c3796750485@nixpkgs.nixlore.dev>
In-Reply-To: <483356@nixpkgs.nixlore.dev>
References: <483356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483356#issuecomment-3796750485
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note: packages that don't use `gstreamer` directly do still depend on it through `webkitgtk`, so we don't really have to worry about this change pulling in unnecessary dependencies.

(Though we will depend on the shared library inside `cargo-tauri.gst-plugin`, which is around 450kB, but IMO that's fine)
