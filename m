From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-hg: remove Bashisms
Date: Sat, 13 Dec 2025 00:12:53 +0000
Message-ID: <468320.r3573956832@nixpkgs.nixlore.dev>
In-Reply-To: <468320@nixpkgs.nixlore.dev>
References: <468320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468320#pullrequestreview-3573956832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think this is a good idea. bash is the standard scripting language we use across almost all shellscripts and the stdenv. I don't think the advantages of dash outweigh its disadvantages like making it harder to write the script and easier to do stupid mistakes. Also a faster startup of the script can't really be relevant in practise for a script which takes easily seconds to run.
