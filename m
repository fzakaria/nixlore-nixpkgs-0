From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-git: fix tag fetching and restore .git hash compatibility for `postCheckout` PR
Date: Wed, 24 Dec 2025 01:57:14 +0000
Message-ID: <473411.c3688396948@nixpkgs.nixlore.dev>
In-Reply-To: <473411@nixpkgs.nixlore.dev>
References: <473411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473411#issuecomment-3688396948
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, restores previous behavior for my derivations without having to manually set fetchTags.
