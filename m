From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alembic: 1.8.8 -> 1.8.12
Date: Wed, 26 Aug 2026 10:14:57 +0000
Message-ID: <450978.c5423852477@nixpkgs.nixlore.dev>
In-Reply-To: <450978@nixpkgs.nixlore.dev>
References: <450978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450978#issuecomment-5423852477
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this update regressed the darwin build.  Now it fails because of a cycle between .dev and .lib.  Hydra doesn't show the reason of failure well: https://hydra.nixos.org/job/nixpkgs/unstable/alembic.aarch64-darwin
