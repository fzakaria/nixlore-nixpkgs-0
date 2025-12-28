From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rakudo: fix wrapper
Date: Sun, 28 Dec 2025 16:19:11 +0000
Message-ID: <474826.c3694861971@nixpkgs.nixlore.dev>
In-Reply-To: <474826@nixpkgs.nixlore.dev>
References: <474826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474826#issuecomment-3694861971
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great thx, is it meaningful to poke upstream about it?

Other distributions usually have `rakudo` in PATH so it shouldn't be a problem.  But having wrapped binaries independent of PATH configurations could also be useful.

This is however a bit more of a hack and we might want to see if it works for general packages.
