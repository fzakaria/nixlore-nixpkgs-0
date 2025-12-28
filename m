From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: move toPythonApplications from by-name to avoid override weirdness
Date: Sun, 28 Dec 2025 22:52:59 +0000
Message-ID: <473624.c3695112862@nixpkgs.nixlore.dev>
In-Reply-To: <473624@nixpkgs.nixlore.dev>
References: <473624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473624#issuecomment-3695112862
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- TBD: e74bcd18062c all-packages: move toPythonApplication packages closer to each other
- NACK: 8019b2dfe50c treewide: move almost all toPythonApplication from by-name to top-level overlay to fix override interface
    - No reason given and I don't understand what this changes
- OK: 7db157f13bde sbom4files: add mainProgram
- OK: 226f6fdb1370 circus, reno: use python3Packages
- TODO: 5e8ee088b8c7 python3Packages.kubernetes-validate: move expression to appropriate place
  - commit message should specify the reason
- OK: 4e62e3d660f6 gfal2-util: remove unneeded overlay
