From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Fri, 15 Aug 2025 20:02:44 +0000
Message-ID: <432183.c3192587090@nixpkgs.nixlore.dev>
In-Reply-To: <432183@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#issuecomment-3192587090
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`heroic-epic-intergration`, IMO should be just defined next to `package.nix` and then `callPackage`-ed directly from `heroic`'s `package.nix`.

For `gogdl` maybe something similar could be done to what I did with `comet-gog` in my PR.
Though it'll be a bit weird that the pinned version is the same as the latest version.
