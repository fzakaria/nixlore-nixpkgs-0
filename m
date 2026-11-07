From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: re-add
Date: Sat, 07 Nov 2026 15:47:59 +0000
Message-ID: <584534.c6709290120@nixpkgs.nixlore.dev>
In-Reply-To: <584534@nixpkgs.nixlore.dev>
References: <584534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584534#issuecomment-6709290120
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suggest naming this package `brave-bin` and `brave-origin-bin`

Seems reasonable although should that be done if there is no plan to add a from source package?.
https://wiki.nixos.org/wiki/Package_naming_conventions says 
> The binary is copied from upstream, not build from source using Nix. A -bin version is only available if a source-based version already exists, and there exists a meaninful difference between the two. An example is the Hashicorp Vault package that doesn't include the web UI, but the -bin version does. 

There's 1 PR without reviews for building brave from source https://www.github.com/NixOS/nixpkgs/pull/551523 but whether or not the maintainers want to merge it depends on if they want to take on such a maintenance burden.
