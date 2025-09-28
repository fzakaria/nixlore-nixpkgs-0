From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 28 Sep 2025 18:43:12 +0000
Message-ID: <446307.c3344092196@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3344092196
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> People who use impermanence might appreciate DynamicUser being disabled (see https://github.com/nix-community/impermanence/issues/254).

Hm... should I add an option where the user can enable/disable it or should I just remove the `DynamicUser` option?
There was a discussion about the `DynamicUser` which you can read here https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2218159097.
