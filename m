From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Wed, 21 Jan 2026 21:09:18 +0000
Message-ID: <481815.c3781177929@nixpkgs.nixlore.dev>
In-Reply-To: <481815@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#issuecomment-3781177929
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oddlama @happysalada @Pandapip1 I was looking over the UPGRADE notes from upstream and they do mention some breaking changes between 0.14.x and 0.15.x -- https://github.com/stalwartlabs/stalwart/blob/main/UPGRADING/v0_15.md#upgrading-from-v014x-to-v015x

Do we want to create separate package pinning it at `0.14.x` and use default pkg for the module as `pkgs.stalwart-014x`?
