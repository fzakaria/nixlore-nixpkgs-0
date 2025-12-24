From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-git: fix tag fetching and restore .git hash compatibility for `postCheckout` PR
Date: Wed, 24 Dec 2025 23:44:14 +0000
Message-ID: <473411.c3690617769@nixpkgs.nixlore.dev>
In-Reply-To: <473411@nixpkgs.nixlore.dev>
References: <473411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473411#issuecomment-3690617769
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> although I've not verified anything using a tag as a ref.

`tests.fetchgit.describe-tag` should guard it.
