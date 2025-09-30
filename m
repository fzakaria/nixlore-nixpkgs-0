From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: fix dir name collision
Date: Tue, 30 Sep 2025 00:23:38 +0000
Message-ID: <447298.c3349482194@nixpkgs.nixlore.dev>
In-Reply-To: <447298@nixpkgs.nixlore.dev>
References: <447298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447298#issuecomment-3349482194
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some manual building, I ran into this, so I guess this should not happen
```
> cargo vendor vendor/ 
error: failed to sync

Caused by:
  found duplicate version of package `flatten-serde-json v1.18.0` vendored from two sources:

        source 1: https://github.com/meilisearch/meilisearch?branch=main#795045c0
        source 2: https://github.com/meilisearch/meilisearch#795045c0
```
