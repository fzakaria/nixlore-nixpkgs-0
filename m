From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Wed, 17 Sep 2025 14:45:07 +0000
Message-ID: <435964.rc2355785382@nixpkgs.nixlore.dev>
In-Reply-To: <435964.patch.03b2128fcc98@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.patch.03b2128fcc98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2355785382
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsavannah/default.nix b/pkgs/build-support/fetchsavannah/default.nix

> Replace each usage of fetchFromSavannah with either a fetchurl mirror or a fetchgit call and adjust as needed.

`fetchurl` and `fetchgit` cannot cover all use cases of `fetchFromSavannah`.

[This issue][1] shows that `fetchgit` fails but `fetchFromSavannah` succeeds.

I am still investigating this issue.  If we can use `fetchgit` for it **correctly** and **efficiently**, I am fine with removing `fetchFromSavannah`.

[1]: https://github.com/NixOS/nixpkgs/issues/436534
