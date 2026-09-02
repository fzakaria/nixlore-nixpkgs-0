From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Wed, 02 Sep 2026 20:29:00 +0000
Message-ID: <553326.c5515948084@nixpkgs.nixlore.dev>
In-Reply-To: <553326@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#issuecomment-5515948084
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any advice about the failing vet check? I could copy the patch, but that seems silly.

We either copy the patch, or expose it for reuse via a `pkgs.libdbusmenu.requireGlib2Patch` passthru-attr with a comment stating `jetbrains-libdbm` needs the same patch.

Honestly, for such a trivial patch we can just copy it.
