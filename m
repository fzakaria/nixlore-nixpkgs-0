From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: mention `allowUnfreePackages` in help text
Date: Sun, 27 Sep 2026 08:31:40 +0000
Message-ID: <547375.c5854225081@nixpkgs.nixlore.dev>
In-Reply-To: <547375@nixpkgs.nixlore.dev>
References: <547375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547375#issuecomment-5854225081
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   Note: Setting `allowUnfreePredicate` will overwrite any changes to `allowUnfreePackages`.

Not sure what is going on here, but that shouldn't actually be the case, the two are meant to compose. Did you notice a case where it doesn't?

[This test is supposed to ensure that this works](https://github.com/NixOS/nixpkgs/blob/e96c6cd23e7145076d0d4a3ef2c298a1615aa9d9/pkgs/stdenv/generic/check-meta-test.nix#L109)
