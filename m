From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extension-update: Fix usage of experimental Nix features
Date: Sun, 20 Jul 2025 22:41:24 +0000
Message-ID: <427027.c3094837517@nixpkgs.nixlore.dev>
In-Reply-To: <427027@nixpkgs.nixlore.dev>
References: <427027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427027#issuecomment-3094837517
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you clarify please? Do we not want to support users who haven't blanket opted-in to this feature in their Nix setup?

FWIW *one* of the calls in the file is already passing this flag, so I figured applying this to the other calls wouldn't be an issue…

https://github.com/NixOS/nixpkgs/blob/d997e4de6e613f82c824d5fd0d29f3e1d5b20a81/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py#L328-L331
