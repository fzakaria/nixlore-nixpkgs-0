From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various: migrate packages to by-name
Date: Fri, 12 Sep 2025 15:00:56 +0000
Message-ID: <442386.r3217123846@nixpkgs.nixlore.dev>
In-Reply-To: <442386@nixpkgs.nixlore.dev>
References: <442386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442386#pullrequestreview-3217123846
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

simple-dftd3 exists in top-level/python-packages.nix and uses `callPackage` to reference `../development/libraries/science/chemistry/simple-dftd3/python.nix`
