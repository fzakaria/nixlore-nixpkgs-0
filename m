From: "manuelVo" <manuelVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eden: add dependency for theming support
Date: Sun, 01 Mar 2026 21:48:14 +0000
Message-ID: <495267.c3981098568@nixpkgs.nixlore.dev>
In-Reply-To: <495267@nixpkgs.nixlore.dev>
References: <495267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495267#issuecomment-3981098568
X-GitHub-Login: manuelVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `QT_PLUGIN_PATH=$(nix build --print-out-paths nixpkgs#kdePackages.plasma-integration)/lib/qt-6/plugins/ eden` (note: I've replaced `p#kdePackages` with `nixpkgs#kdePackages` - I guess that's the same?) doesn't fix the theming.
