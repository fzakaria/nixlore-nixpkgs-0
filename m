From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/formats.nix JSON to YAML conversion seems unable to produce literal block scalar values
Date: Wed, 26 Aug 2026 22:56:18 +0000
Message-ID: <465776.c5432056952@nixpkgs.nixlore.dev>
In-Reply-To: <465776@nixpkgs.nixlore.dev>
References: <465776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465776#issuecomment-5432056952
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are using a newer remarshal version for yaml_1_1, so maybe the yaml formatter can be adapted to your need now? 

Fwiw: While I maintain remarshal, I do not maintain `pkgs.formats`.
