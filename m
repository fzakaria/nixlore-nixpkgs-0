From: "pgost" <pgost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamma-launcher: AttributeError: 'NoneType' object has no attribute 'unpackinfo'
Date: Tue, 28 Jul 2026 17:42:59 +0000
Message-ID: <545945.c5107660435@nixpkgs.nixlore.dev>
In-Reply-To: <545945@nixpkgs.nixlore.dev>
References: <545945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545945#issuecomment-5107660435
X-GitHub-Login: pgost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the FDDA Redone Fixes mod is obsolete and may be a broken link. I'm not sure if the issue falls on gamma-launcher or its gamma sources, but I think it should be upstream. The package might just need a version bump.

A workaround is to edit `<GAMMA Folder>/.Grok's Modpack Installer/G.A.M.M.A/modpack_data/modlist.txt` and remove the line for it.

I'm also getting loads of connection reset errors and a vpn helps in my case.
