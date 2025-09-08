From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uv: init
Date: Mon, 08 Sep 2025 22:02:10 +0000
Message-ID: <429813.c3268167343@nixpkgs.nixlore.dev>
In-Reply-To: <429813@nixpkgs.nixlore.dev>
References: <429813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429813#issuecomment-3268167343
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR, although the intent seems right and some effort is taken to make things work, its the wrong solution. nixld is a solution Nix user can take for very special use cases and mostly they know when they do that. Local dev first is the way things should be handled. 

Dev shells will handle correct setup of tools altough its not easy with python.

Nixld is a "hack"/magic :) and workaround such that out-of-line managed libs/exes which link to non-nixstored libraries magically still work.
