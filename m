From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard-rs: 0.9.4 -> 0.9.5
Date: Mon, 02 Nov 2026 16:54:55 +0000
Message-ID: <582062.r5740144455@nixpkgs.nixlore.dev>
In-Reply-To: <582062@nixpkgs.nixlore.dev>
References: <582062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582062#pullrequestreview-5740144455
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. src hash matches (rebuilt v0.9.5 from git), cargoHash is right, builds on x86_64-linux with tests passing (37 + 18). wl-copy/wl-paste --version report 0.9.5, wl-paste --watch is there, man pages and completions install. no compositor here so I didn't try a real copy/paste. upstream change is a single panic fix in the Watcher. unrelated nit: installShellFiles is in both nativeBuildInputs and buildInputs.

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
