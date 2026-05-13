From: "moversity" <moversity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_4: 2.4.1 -> 2.4.2
Date: Wed, 13 May 2026 13:36:51 +0000
Message-ID: <519604.c4441561972@nixpkgs.nixlore.dev>
In-Reply-To: <519604@nixpkgs.nixlore.dev>
References: <519604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519604#issuecomment-4441561972
X-GitHub-Login: moversity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall thanks for pointing this out, I agree that we shouldn't follow my suggestions from above. I would however propose to add the patch https://github.com/openzfs/zfs/commit/6f5ee6c173feb7abbda3c2a73cb17b3e5a182779 that's proposed in the issue in zfs as it's already approved there: https://github.com/openzfs/zfs/pull/18529

EDIT: albeit the CI checks are still running so I'd wait for them to pass.
