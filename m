From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediafire_rs: init at 0.2.3
Date: Sat, 21 Nov 2026 23:35:19 +0000
Message-ID: <591453.c7070972407@nixpkgs.nixlore.dev>
In-Reply-To: <591453@nixpkgs.nixlore.dev>
References: <591453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591453#issuecomment-7070972407
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work via `pkgsStatic.mediafire_rs`, and upstream releases for Linux/macOS/Windows (but I don't know if the derivation needs anything extra for Darwin), so it seems like the usual practice is to set `meta.platforms = lib.platforms.all;`?
