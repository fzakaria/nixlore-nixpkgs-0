From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-serve-ng: fails to launch with core dump
Date: Thu, 31 Jul 2025 18:18:22 +0000
Message-ID: <429791.c3140924754@nixpkgs.nixlore.dev>
In-Reply-To: <429791@nixpkgs.nixlore.dev>
References: <429791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429791#issuecomment-3140924754
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this fixed with [#429867](https://github.com/NixOS/nixpkgs/pull/429867)?

I can't seem to get my system to build the package for this PR. I tried manually overriding the src attribute and/or importing your fork of nixpkgs, but the partial override fails to build and the import fails to eval due to flakes not providing builtins.currentSystem
