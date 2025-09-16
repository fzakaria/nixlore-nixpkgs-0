From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exaile: plugin says "TLS Support is not available"
Date: Tue, 16 Sep 2025 02:24:00 +0000
Message-ID: <442879.c3294614776@nixpkgs.nixlore.dev>
In-Reply-To: <442879@nixpkgs.nixlore.dev>
References: <442879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442879#issuecomment-3294614776
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems reasonable, but I can't reproduce on my nixos-25.05/sway system -- the wikipedia plugin works fine.

The most reasonable pattern I'm seeing in nixpkgs seems to be adding `--prefix GIO_EXTRA_MODULES : ${glib-networking}/lib/gio/modules` to `wrapProgram`. I don't really want to submit a patch myself at this point unless I can verify it resolves the issue. Would be nice to understand what environmental factors cause the issue on some systems and not others too.
