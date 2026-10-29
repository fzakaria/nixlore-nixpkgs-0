From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.chromadb: update dependencies
Date: Thu, 29 Oct 2026 16:42:31 +0000
Message-ID: <580508.c6502705793@nixpkgs.nixlore.dev>
In-Reply-To: <580508@nixpkgs.nixlore.dev>
References: <580508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580508#issuecomment-6502705793
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay the GH runner worked, only the aarch64 crashed for unrelated reasons.
Results can be found here:
https://github.com/axodentally/nixpkgs-review-gha/actions/runs/40883248496

with results for x86_64-linux being:

Details
{
  "additional_packages": [],
  "checkout": "merge",
  "commit": "f5d500835edf59e435a8f5be5e55bee83de82592",
  "extra-nixpkgs-config": null,
  "included_prs": [],
  "only_packages": [],
  "package_regex": [],
  "pkgs": null,
  "pr": 580508,
  "result": {
    "blacklisted": [],
    "broken": [],
    "built": [
      {
        "aliases": [],
        "name": "python313Packages.chromadb"
      },
      {
        "aliases": [],
        "name": "python313Packages.langchain-chroma"
      },
      {
        "aliases": [],
        "name": "python314Packages.chromadb"
      },
      {
        "aliases": [],
        "name": "python314Packages.langchain-chroma"
      },
      {
        "aliases": [],
        "name": "python314Packages.llama-index-vector-stores-chroma"
      },
      {
        "aliases": [],
        "name": "python313Packages.llama-index-vector-stores-chroma"
      },
      {
        "aliases": [],
        "name": "open-webui"
      }
    ],
    "failed": [
      {
        "aliases": [],
        "name": "crewai"
      },
      {
        "aliases": [],
        "name": "python313Packages.crewai"
      },
      {
        "aliases": [],
        "name": "python314Packages.crewai"
      },
      {
        "aliases": [],
        "name": "seagoat"
      },
      {
        "aliases": [],
        "name": "vectorcode"
      },
      {
        "aliases": [],
        "name": "vimPlugins.vectorcode-nvim"
      }
    ],
    "non_existent": [],
    "tests": [],
    "still_failing": [],
    "unsupported": []
  },
  "skip_packages": [],
  "skip_packages_regex": [],
  "system": "x86_64-linux",
  "fetchCmd": null,
  "nixConfig": {
    "sandbox": "true"
  },
  "head": "f5d500835edf59e435a8f5be5e55bee83de82592",
  "base": "719ed485930f2809aee515516ca2b4037576ac3e",
  "merge": "90d4dee4d61779b571e3c8a6f6da06a8162c8c2a"
}
