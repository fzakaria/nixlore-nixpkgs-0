From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy-loggers: cleanup, fix on python>=3.14
Date: Wed, 21 Jan 2026 12:22:20 +0000
Message-ID: <482129.c3777821262@nixpkgs.nixlore.dev>
In-Reply-To: <482129@nixpkgs.nixlore.dev>
References: <482129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482129#issuecomment-3777821262
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python314Packages.spacy-loggers` is failing because of `python314Packages.wandb` (addressed by https://github.com/NixOS/nixpkgs/pull/482115).
