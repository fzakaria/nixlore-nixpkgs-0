From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Mon, 01 Sep 2025 16:30:55 +0000
Message-ID: <436779.c3242882585@nixpkgs.nixlore.dev>
In-Reply-To: <436779@nixpkgs.nixlore.dev>
References: <436779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436779#issuecomment-3242882585
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If such changes are done to the coq packages, they should probably also be reflected to the rocq package.

it seems that on the rocq side, they all refer to pkgs/build-support/coq/meta-fetch/default.nix for fetch logic e.g.  https://github.com/NixOS/nixpkgs/blob/c1deb0a4ba8dbdd8b255271d89a8ca23911f0752/pkgs/build-support/rocq/default.nix#L104

rocq package set will get hash support once this implementation is merged (well this also implies more package to test for me lol)
