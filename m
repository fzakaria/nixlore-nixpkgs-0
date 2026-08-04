From: "vietNGit" <vietNGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian: Cannot build obsidian-1.13.4 on aarch64-darwin
Date: Tue, 04 Aug 2026 17:35:07 +0000
Message-ID: <549208.c5182521111@nixpkgs.nixlore.dev>
In-Reply-To: <549208@nixpkgs.nixlore.dev>
References: <549208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549208#issuecomment-5182521111
X-GitHub-Login: vietNGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After checking it again, I think the second nixpkg lock rev is from home-manager, I fix it so that it now follows nixpkgs rev, then I ran `darwin-rebuild switch` again with obsidian available and it gives the same error as above. The lock reference is now unified to 
```
nixpkgs": {
      "locked": {
        "lastModified": 1785747939,
        "narHash": "sha256-D740uKsMbgsfK2oaDenJLLPIZfq7W0/g4KN/Fls8eKs=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "104240a772428cc2e20d8fd86c9ddbb886bbaff2",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
Which is after the commit you mention I think
