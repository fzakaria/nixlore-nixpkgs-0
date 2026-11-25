From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crowdstrike-falconpy: rename from falconpy
Date: Wed, 25 Nov 2026 12:00:35 +0000
Message-ID: <592960.r6057210698@nixpkgs.nixlore.dev>
In-Reply-To: <592960@nixpkgs.nixlore.dev>
References: <592960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592960#pullrequestreview-6057210698
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/development/python-modules/falconpy/default.nix` -> `pkgs/development/python-modules/crowdstrike-falconpy/default.nix`

and then adjust `pkgs/top-level/python-packages.nix` and add an alias to `pkgs/top-level/python-aliases.nix` for the consumers, especially as it's a leaf package which often indicates that users are relaying on it outside of Nixpkgs.
