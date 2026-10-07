From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.05 iteration 8 - 2026-09-29
Date: Wed, 07 Oct 2026 04:55:23 +0000
Message-ID: <568258.c6031216280@nixpkgs.nixlore.dev>
In-Reply-To: <568258@nixpkgs.nixlore.dev>
References: <568258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568258#issuecomment-6031216280
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.social-auth-core` seems to be in a tough situation, mixing "security" bullets with breaking changes in their releases.  Following semantic versioning is nice, but freezing an old vulnerable version isn't a great alternative to upgrading.  Also failures: the current version here fails tests, but if I upgrade, it complains that `python3Packages.requests` is too old 😢 

I personally give up on this one and it will just break.  Anyone is welcome to do better.
