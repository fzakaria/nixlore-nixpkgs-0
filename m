From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: reload if rule-file was changed
Date: Wed, 19 Nov 2025 21:31:23 +0000
Message-ID: <460903.r3484822135@nixpkgs.nixlore.dev>
In-Reply-To: <460903@nixpkgs.nixlore.dev>
References: <460903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460903#pullrequestreview-3484822135
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh - does reloading on a string config option work? All the other `environment.etc` reload from a changed source derivation. E.g.:
https://github.com/NixOS/nixpkgs/blob/73cffb5ad2e1fb0c16613d9ce56e75ef1111db1b/nixos/modules/system/boot/resolved.nix#L193-L201

So is this even the correct approach here?
