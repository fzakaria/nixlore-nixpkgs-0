From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] Merge master into staging-nixos
Date: Sun, 28 Dec 2025 20:45:09 +0000
Message-ID: <474878.c3695035124@nixpkgs.nixlore.dev>
In-Reply-To: <474878@nixpkgs.nixlore.dev>
References: <474878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474878#issuecomment-3695035124
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know what's up with nix in the eval workflow, seems very fishy:

https://github.com/NixOS/nixpkgs/actions/runs/20559186490/job/59047520123?pr=474878#step:8:31

EDIT: Ah I see it's the expected way to first try to fetch stuff from cachix.
