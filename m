From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epkowa: disable pipefail for rpm2cpio|cpio install phases
Date: Wed, 02 Sep 2026 10:15:05 +0000
Message-ID: <556059.c5507993537@nixpkgs.nixlore.dev>
In-Reply-To: <556059@nixpkgs.nixlore.dev>
References: <556059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556059#issuecomment-5507993537
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you should probably restore pipefail at the end of installPhase, otherwise all subsequent phases plus setup.sh code is affected by the change.
