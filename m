From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Aqueous init
Date: Mon, 02 Nov 2026 18:36:13 +0000
Message-ID: <581621.c6585165113@nixpkgs.nixlore.dev>
In-Reply-To: <581621@nixpkgs.nixlore.dev>
References: <581621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581621#issuecomment-6585165113
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for fixing that up. Unfortunately, right now the package doesn't meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md), in particular the requirements that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. Because of that I'm going to close this PR for now, but you're welcome to resubmit later after it grows some more :)

One other potential option to pursue could be the [Nix User Repository](https://github.com/nix-community/NUR), which is much more permissive in it's requirements. The beauty of Nix is that it's incredibly easy to make and use your own packages; not everything needs to be in Nixpkgs!
