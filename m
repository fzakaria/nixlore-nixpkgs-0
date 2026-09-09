From: "kjanat" <kjanat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Wed, 09 Sep 2026 13:18:02 +0000
Message-ID: <561437.c5602499794@nixpkgs.nixlore.dev>
In-Reply-To: <561437@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#issuecomment-5602499794
X-GitHub-Login: kjanat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @voidlily, thanks for putting this together! I've been testing source packaging in NixOS WSL and opened kjanat/actionlint#151 with a flake, a reusable package recipe, and fixes for running the full test suite without Git metadata.

One detail I found while testing your proposal: the version linker symbol is `actionlint.kjanat.dev.version`. The current symbol leaves `-version` reporting `(devel)`.

Is there anything on the actionlint side that would help with your PR, or anything you'd like me to check?
