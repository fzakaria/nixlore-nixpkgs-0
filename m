From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Fri, 19 Dec 2025 23:11:24 +0000
Message-ID: <432529.c3676967020@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3676967020
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i made some progress - got the hard-coded branch to work (see link above).
so @roberth was right on that approach looking valid, at least.

i then tried to split that logic to slightly better resemble @ibizaman's PR here, and at least [managed to](https://github.com/KiaraGrouwstra/nixpkgs/compare/ff06bd3398fb1bea6c937039ece7e7c8aa396ebf...contracts-split-blocks#files_bucket) sort of split out a `restic` block from the `fileBackup` contract ([diff](https://github.com/KiaraGrouwstra/nixpkgs/compare/contracts-split-out...contracts-split-blocks#files_bucket)), tho so far without using the module system for the latter yet.

an attempt to [fix that](https://github.com/KiaraGrouwstra/nixpkgs/commit/10dc416da3d8c068556015f4d74c7a140d693d95) (primarily see change on `restic.nix`) still failed (see commit message there).

i gotta admit tho that @roberth's `attrsWith` comment went over my head.
