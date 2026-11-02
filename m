From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sieve-editor-gui: 0.6.1-unstable-2025-03-12 -> 0.6.1-unstable-2026-04-21, unpin nodejs_22 and fix build
Date: Mon, 02 Nov 2026 14:33:55 +0000
Message-ID: <582246.c6579787703@nixpkgs.nixlore.dev>
In-Reply-To: <582246@nixpkgs.nixlore.dev>
References: <582246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582246#issuecomment-6579787703
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `-y` to the zip command, so it keeps the symlinks in electron.dist. This reduces the final package's size from 843M to 285M on macOS.
