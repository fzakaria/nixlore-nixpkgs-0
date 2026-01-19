From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Include transitive dlopen dependencies for musl
Date: Mon, 19 Jan 2026 09:14:14 +0000
Message-ID: <475746.c3767253628@nixpkgs.nixlore.dev>
In-Reply-To: <475746@nixpkgs.nixlore.dev>
References: <475746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475746#issuecomment-3767253628
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand auto-patchelf.py, but as a musl user this looks like it would be an improvement.  It's still not the ideal solution (which would be to have systemd load dlopen dependencies using absolute paths), because it won't work if something in a different derivation dlopens a library that uses .note.dlopen.
