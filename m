From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: fix incorrect changelogs
Date: Sun, 03 May 2026 18:34:29 +0000
Message-ID: <514132.c4366873186@nixpkgs.nixlore.dev>
In-Reply-To: <514132@nixpkgs.nixlore.dev>
References: <514132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514132#issuecomment-4366873186
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.mrsqm` is a bit broken: Martin's script mistakenly [downgraded it](https://github.com/NixOS/nixpkgs/commit/24926832e0d8301e47bfd2d11e847603609fdd6e), despite 0.0.7 being [the proper latest version](https://github.com/mlgig/mrsqm/releases), but in 0.0.7 tests fail and i'm sadly not invested enough into fixing them
