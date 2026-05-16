From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.smpclient: 6.0.0 -> 7.0.1
Date: Sat, 16 May 2026 02:34:05 +0000
Message-ID: <520696.c4465193373@nixpkgs.nixlore.dev>
In-Reply-To: <520696@nixpkgs.nixlore.dev>
References: <520696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520696#issuecomment-4465193373
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @hexa @dotlambda — would either of you have a moment to look at this? Upstream migrated the build system from `poetry-core` / `poetry-dynamic-versioning` to `hatchling` / `hatch-vcs`, plus adds the `mcuimg` script and bumps `bleak` to `>=2.0.0` (already satisfied in nixpkgs). Build + 182 tests pass on x86_64-linux. Thanks!
