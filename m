From: "OrionOth" <OrionOth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 13 Dec 2025 06:22:06 +0000
Message-ID: <446307.c3649034865@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3649034865
X-GitHub-Login: OrionOth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you're refactoring, there's a spelling error from the old version here: `localAcquisisionFile = pkgs.writeText "local_acquisisions.yaml"`. This should be spelled "acquisitions".
I'm also running into the issue there where it generates JSON instead of YAML.
