From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: not pulled from cache using nixos-unstable instead of nixpks-unstable
Date: Fri, 05 Sep 2025 09:02:35 +0000
Message-ID: <440352.c3257617856@nixpkgs.nixlore.dev>
In-Reply-To: <440352@nixpkgs.nixlore.dev>
References: <440352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440352#issuecomment-3257617856
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im pretty sure, yeah, i also have the follow input everywhere, here is my flake.lock if it helps :)

By the way, thank you for taking your time here, I appreciate it!

Details
```json
{
  "nodes": {
    "base": {
      "inputs": {
        "darwin": "darwin",
        "home-manager": "home-manager",
        "nh": "nh",
        "nixcord": "nixcord",
        "nixkit": "nixkit",
        "nixpkgs": "nixpkgs"
      },
      "locked": {
        "lastModified": 1757060576,
        "narHash": "sha256-9n7V4g5xrkL4153kiq+i04kKSza+nbmlpLBYlPiJ9e0=",
        "path": "REDACTED/nix-base/",
        "type": "path"
      },
      "original": {
        "path": "REDACTED/nix-base/",
        "type": "path"
      }
    },
    "darwin": {
      "inputs": {
        "nixpkgs": [
          "base",
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1757015938,
        "narHash": "sha256-1qBXNK/QxEjCqIoA2DxWn5gqM8rVxt+OxKodXu1GLTY=",
        "rev": "eaacfa1101b84225491d2ceae9549366d74dc214",
        "revCount": 2242,
        "type": "tarball",
        "url": "https://api.flakehub.com/f/pinned/nix-darwin/nix-darwin/0.1.2242%2Brev-eaacfa1101b84225491d2ceae9549366d74dc214/01991660-5f03-7be0-90d8-daf9a5edf813/source.tar.gz"
      },
      "original": {
        "type": "tarball",
        "url": "https://flakehub.com/f/nix-darwin/nix-darwin/0.1.tar.gz"
      }
    },
    "flake-compat": {
      "locked": {
        "lastModified": 1733328505,
        "narHash": "sha256-NeCCThCEP3eCl2l/+27kNNK7QrwZB1IJCrXfrbv5oqU=",
        "rev": "ff81ac966bb2cae68946d5ed5fc4994f96d0ffec",
        "revCount": 69,
        "type": "tarball",
        "url": "https://api.flakehub.com/f/pinned/edolstra/flake-compat/1.1.0/01948eb7-9cba-704f-bbf3-3fa956735b52/source.tar.gz?rev=ff81ac966bb2cae68946d5ed5fc4994f96d0ffec&revCount=69"
      },
      "original": {
        "type": "tarball",
        "url": "https://flakehub.com/f/edolstra/flake-compat/1.tar.gz"
      }
    },
    "flake-parts": {
      "inputs": {
        "nixpkgs-lib": "nixpkgs-lib"
      },
      "locked": {
        "lastModified": 1754091436,
        "narHash": "sha256-XKqDMN1/Qj1DKivQvscI4vmHfDfvYR2pfuFOJiCeewM=",
        "owner": "hercules-ci",
        "repo": "flake-parts",
        "rev": "67df8c627c2c39c41dbec76a1f201929929ab0bd",
        "type": "github"
      },
      "original": {
        "owner": "hercules-ci",
        "repo": "flake-parts",
        "type": "github"
      }
    },
    "home-manager": {
      "inputs": {
        "nixpkgs": [
          "base",
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1756991914,
        "narHash": "sha256-4ve/3ah5H/SpL2m3qmZ9GU+VinQYp2MN1G7GamimTds=",
        "rev": "b08f8737776f10920c330657bee8b95834b7a70f",
        "revCount": 5351,
        "type": "tarball",
        "url": "https://api.flakehub.com/f/pinned/nix-community/home-manager/0.1.5351%2Brev-b08f8737776f10920c330657bee8b95834b7a70f/019914e2-300d-7201-a5fe-05ba1b490e91/source.tar.gz"
      },
      "original": {
        "type": "tarball",
        "url": "https://flakehub.com/f/nix-community/home-manager/0.1.tar.gz"
      }
    },
    "nh": {
      "inputs": {
        "nixpkgs": [
          "base",
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1756801442,
        "narHash": "sha256-uNaSFIlyJRsvcMNoN7gxkhr7V6gORtQVUEfFQnwTdWQ=",
        "owner": "nix-community",
        "repo": "nh",
        "rev": "f3095b9f00092717a694f39a2723fb04e3f575e0",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "repo": "nh",
        "type": "github"
      }
    },
    "nixcord": {
      "inputs": {
        "flake-compat": "flake-compat",
        "flake-parts": "flake-parts",
        "nixpkgs": [
          "base",
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1757035152,
        "narHash": "sha256-XMwzR/QY6WhwW6bXr8RVi9C+0ZPrrezgmkVyMiMKrcg=",
        "owner": "kaylorben",
        "repo": "nixcord",
        "rev": "a34d2f6ec22197a6b21495921e2fb753d36d801a",
        "type": "github"
      },
      "original": {
        "owner": "kaylorben",
        "repo": "nixcord",
        "type": "github"
      }
    },
    "nixkit": {
      "inputs": {
        "nixpkgs": [
          "base",
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1756799375,
        "narHash": "sha256-2Ny6cykraq+ownWC7H9pZPdeMKa8NN4uVR4zvZem3Ms=",
        "owner": "frostplexx",
        "repo": "nixkit",
        "rev": "0280b74d94fbe96f9b8afd44d3941a3f2f941a48",
        "type": "github"
      },
      "original": {
        "owner": "frostplexx",
        "repo": "nixkit",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1756787288,
        "narHash": "sha256-rw/PHa1cqiePdBxhF66V7R+WAP8WekQ0mCDG4CFqT8Y=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "d0fc30899600b9b3466ddb260fd83deb486c32f1",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs-lib": {
      "locked": {
        "lastModified": 1753579242,
        "narHash": "sha256-zvaMGVn14/Zz8hnp4VWT9xVnhc8vuL3TStRqwk22biA=",
        "owner": "nix-community",
        "repo": "nixpkgs.lib",
        "rev": "0f36c44e01a6129be94e3ade315a5883f0228a6e",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "repo": "nixpkgs.lib",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "base": "base",
        "darwin": [
          "base",
          "darwin"
        ],
        "home-manager": [
          "base",
          "home-manager"
        ],
        "nixcord": [
          "base",
          "nixcord"
        ],
        "nixpkgs": [
          "base",
          "nixpkgs"
        ]
      }
    }
  },
  "root": "root",
  "version": 7
}

```
