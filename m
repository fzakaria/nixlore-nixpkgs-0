From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine: 10.0->11.0 and wine-staging: 10.20->11.1
Date: Mon, 02 Feb 2026 18:37:28 +0000
Message-ID: <484145.c3836978908@nixpkgs.nixlore.dev>
In-Reply-To: <484145@nixpkgs.nixlore.dev>
References: <484145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484145#issuecomment-3836978908
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would it be correct to deprecate warning

Basically, evaluating attributes from `top-level/all-packages.nix` should not warn. I guess it is thinkable to rename the deprecated versions to `-legacy-32bit` or something, then add aliases in `aliases.nix` for the normal names, with the aliases issuing warnings?
