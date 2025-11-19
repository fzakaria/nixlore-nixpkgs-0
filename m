From: "basn" <basn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] equibop: 2.1.7 -> 3.1.7
Date: Wed, 19 Nov 2025 19:45:58 +0000
Message-ID: <456790.c3554360697@nixpkgs.nixlore.dev>
In-Reply-To: <456790@nixpkgs.nixlore.dev>
References: <456790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456790#issuecomment-3554360697
X-GitHub-Login: basn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am unable to reproduce a build failure, would you happen to have more detailed logs for the failure?
weird, maybe its me?
i dont get any log but it says:
error: hash mismatch in fixed-output derivation '/nix/store/s3xl5grm9vxy531r0i9x7l6mi8qv5f63-equibop-modules-3.1.0.drv':
         specified: sha256-DhwojLP6xbk6d7lIyfzkMamTN7e7tLZAh8jqA8aYy0Q=
            got:    sha256-ErEIgnMJcvUeB0UjJ3/J9K53fnHSSSDNxR6eHQP9VAI=
error: Cannot build '/nix/store/bskaqyxdv0kaw5qabka8d8mvl548aasx-equibop-3.1.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hv05cihry0qa7pipw62nph22h1n2icnx-equibop-3.1.0
error: Cannot build '/nix/store/dmh63wcjj7b7kqvi3zg2a7zggd9phdk3-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r9v3rz644yja4l3l1kk2g1qf5d6qrnb7-review-shell
