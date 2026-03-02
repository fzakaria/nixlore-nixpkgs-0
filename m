From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsel: init at 3.1.0
Date: Mon, 02 Mar 2026 17:23:15 +0000
Message-ID: <495743.c3985789311@nixpkgs.nixlore.dev>
In-Reply-To: <495743@nixpkgs.nixlore.dev>
References: <495743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495743#issuecomment-3985789311
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The application describes itself as "for GNU/Linux and *BSD"

I've changed `meta.platforms` to `with lib.platforms; linux ++ freebsd ++ openbsd ++ netbsd` to reflect this.
