From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: fix mingw build
Date: Sun, 28 Jun 2026 15:57:02 +0000
Message-ID: <534407.c4826623735@nixpkgs.nixlore.dev>
In-Reply-To: <534407@nixpkgs.nixlore.dev>
References: <534407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534407#issuecomment-4826623735
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or is this a sqlite tcl specific issue?

Not sure tbh. Might be worthwhile to disable tcl bindings in sqlite for now if the fix is non-obvious. I'm not even sure it's supposed to build on mingw...
