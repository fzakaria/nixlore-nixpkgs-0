From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oelint-adv: 8.2.2 -> 9.7.1
Date: Sat, 16 May 2026 02:34:15 +0000
Message-ID: <520698.c4465193713@nixpkgs.nixlore.dev>
In-Reply-To: <520698@nixpkgs.nixlore.dev>
References: <520698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520698#issuecomment-4465193713
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @GaetanLepage — would you have a moment to review? This bundles two related bumps (oelint-parser 8.9.1 -> 8.11.2 and oelint-adv 8.2.2 -> 9.7.1) since the latter requires `oelint-parser ~= 8.11`. Upstream replaced `setup.cfg` with `pyproject.toml` for oelint-adv 9.x, so the `postPatch` substitution target is updated. This supersedes #506486 (which was already approved but only bumps oelint-parser). Build + 4021 tests pass for oelint-adv, 177 tests pass for oelint-parser. Thanks!
