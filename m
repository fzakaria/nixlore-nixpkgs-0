From: "OrionOth" <OrionOth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 17 Dec 2025 23:01:09 +0000
Message-ID: <446307.c3667523725@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3667523725
X-GitHub-Login: OrionOth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there isn't an easy way to generate YAML from a nix attribute set because it uses JSON anyhow. Do you get an error due to the JSON format inside a yaml file?

I had thought I was, but it turns out it was just not able to acquire systemd logs. I've mostly resolved that by updating to 1.7.4 which refactors the systemd acquisition system, and the review above should hopefully resolve the rest of it.
Thanks for working on this!
