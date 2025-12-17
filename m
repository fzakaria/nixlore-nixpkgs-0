From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 17 Dec 2025 21:44:30 +0000
Message-ID: <446307.c3667328928@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3667328928
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While you're refactoring, there's a spelling error from the old version here: `localAcquisisionFile = pkgs.writeText "local_acquisisions.yaml"`. This should be spelled "acquisitions". I'm also running into the issue there where it generates JSON instead of YAML.

Good point. Thank you for the information!

@OrionOth according to my research it looks like that there isn't an easy way to generate YAML from a nix attribute set (https://github.com/NixOS/nixpkgs/blob/master/lib/generators.nix#L907-L923) because it uses JSON anyhow. Do you get an error due to the JSON format inside a yaml file?
