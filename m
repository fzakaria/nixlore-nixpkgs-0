From: "vietNGit" <vietNGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian: Cannot build obsidian-1.13.4 on aarch64-darwin
Date: Tue, 04 Aug 2026 17:21:02 +0000
Message-ID: <549208.c5182383309@nixpkgs.nixlore.dev>
In-Reply-To: <549208@nixpkgs.nixlore.dev>
References: <549208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549208#issuecomment-5182383309
X-GitHub-Login: vietNGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry but I'm not sure why I have 2 nixpkgs references in my lock file. The nixpkgs_2 is after that commit, nixpkgs is before. Here's my nixpkgs lock references:
```
nixpkgs": {
      "locked": {
        "lastModified": 1785141334,
        "narHash": "sha256-kh35kIx7el4Jk8Ki3BH9/Pn1eZYSYLJ6LMALos0zOy0=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "38a4887411571457d700c51c64a6e49ead2ed5ab",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs_2": {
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

Thank you for having a look at this 🙏🏽
