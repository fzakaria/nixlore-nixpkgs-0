From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetchMinimal: allow downstream overrides
Date: Wed, 20 May 2026 00:48:05 +0000
Message-ID: <521148.c4493486459@nixpkgs.nixlore.dev>
In-Reply-To: <521148@nixpkgs.nixlore.dev>
References: <521148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521148#issuecomment-4493486459
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another advantage would be that r-ryantm should stop creating PRs for both `fastfetch` and `fastfetchMinimal` (but maybe there's also another way to tell it to not do that?).

Yes, we can add `# nixpkgs-update: no auto update` to stop it from creating PRs for the package.

https://wiki.nixos.org/wiki/Nixpkgs/Automatic_Updates
