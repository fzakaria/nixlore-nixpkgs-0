From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.tombi-toml.tombi: init at 0.7.7
Date: Sat, 13 Dec 2025 10:53:29 +0000
Message-ID: <470188.c3649211104@nixpkgs.nixlore.dev>
In-Reply-To: <470188@nixpkgs.nixlore.dev>
References: <470188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470188#issuecomment-3649211104
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extensions may be architecture-specific; for extensions containing ELF files, the ELF path needs to be replaced or patchelf needs to be used. Extensions also require some basic testing. https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
