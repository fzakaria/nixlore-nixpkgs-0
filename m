From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw, fteqw-dedicated, fteqcc: move to by-name
Date: Sun, 08 Nov 2026 15:20:10 +0000
Message-ID: <581678.c6723266497@nixpkgs.nixlore.dev>
In-Reply-To: <581678@nixpkgs.nixlore.dev>
References: <581678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581678#issuecomment-6723266497
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame if you really want to go forward with this then sure, but I'm currently in talks with the FTEQW people about resolving a minor bug before making a PR that rewrites this whole thing into a single derivation that uses CMake instead.

So if this is crucial to the organizational structure of the codebase then go nuts, but otherwise I'd maybe consider not spending time on this one.

edit:

Added the PR for tracking here: #584981
