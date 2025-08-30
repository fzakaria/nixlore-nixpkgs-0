From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/vim: fix instructions on vim-plugins-updater update
Date: Sat, 30 Aug 2025 08:53:18 +0000
Message-ID: <438307.r3170969839@nixpkgs.nixlore.dev>
In-Reply-To: <438307@nixpkgs.nixlore.dev>
References: <438307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438307#pullrequestreview-3170969839
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

suggestion: I think it would be more intuitive and more robust to leave the documentation as is and to fix the script to normalise the plugin name arguments. 

If we don't do that, there's also the CLI help that would need to be modified: 

https://github.com/NixOS/nixpkgs/blob/1e71cad6e484919d7e67952ce4ffd90ee10f4346/maintainers/scripts/pluginupdate-py/pluginupdate.py#L675-L680

issue: This PR has a bunch of unrelated formatting changes. 
Please either undo them or put them in a separate commit (I don't think they're necessary so they should probably be undone).
