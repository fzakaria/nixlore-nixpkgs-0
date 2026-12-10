From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: enable structuredAttrs
Date: Thu, 10 Dec 2026 05:58:46 +0000
Message-ID: <600061.r6274604961@nixpkgs.nixlore.dev>
In-Reply-To: <600061@nixpkgs.nixlore.dev>
References: <600061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600061#pullrequestreview-6274604961
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Note that the man page path are broken (`/nix/store/a39bd094zd375siywpr6lzrs2vq3icmx-mtools-4.0.50/etc/mtools.conf` does not exists as this store path only contains `bin`). This is not a regression however, because it was broken before. CC @quantenzitrone

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
