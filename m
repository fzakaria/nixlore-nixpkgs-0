From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Fri, 23 Oct 2026 12:46:33 +0000
Message-ID: <575988.c6365207680@nixpkgs.nixlore.dev>
In-Reply-To: <575988@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#issuecomment-6365207680
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am fairly certain we don't, but would like the eyes of actual package maintainers. `freetype`/`fontconfig`/`libxft` build fine against `libpng` (the 1.6 variant) on `i686- linux`, and as far as i can tell quartus-prime doesn't actually directly depend on `libpng12` (nor `libpng`) in a way that could cause problems due to symbol collisions. I am currently working on removing `libpng12` due to its security issues and stumbled over this. My current plan is to remove this section of the package recipe in my upcoming PR, link back here, and either wait for this PR to be done, drop the section in mine, or cherry-pick a commit dropping the section from here into mine.
