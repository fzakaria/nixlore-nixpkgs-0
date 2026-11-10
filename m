From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pulumi-*: fix eval with non-default python
Date: Tue, 10 Nov 2026 21:14:27 +0000
Message-ID: <586297.r5849511511@nixpkgs.nixlore.dev>
In-Reply-To: <586297@nixpkgs.nixlore.dev>
References: <586297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586297#pullrequestreview-5849511511
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

elegant

cc @mweinelt for sanity

To aid reading: 

* these get overridden: https://github.com/NixOS/nixpkgs/blob/f4a03c008967841f2a0b3cb7c436fc6fc31671f6/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix#L182 
* affecting these inputs: https://github.com/NixOS/nixpkgs/blob/f4a03c008967841f2a0b3cb7c436fc6fc31671f6/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix#L45-L52
