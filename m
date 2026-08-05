From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add MODULE_DECOMPRESS to common-config.nix
Date: Wed, 05 Aug 2026 06:31:18 +0000
Message-ID: <546157.c5188377961@nixpkgs.nixlore.dev>
In-Reply-To: <546157@nixpkgs.nixlore.dev>
References: <546157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546157#issuecomment-5188377961
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that MODULE_DECOMPRESS is cool and useful and should go in, but assuming we fix the breakage in the few modules which are manually invoking xz with incompatible flags, what prevents this from reoccurring going forward with new modules? And are the above xz flags optimal? And how can we define those xz flags so that they can be reused and not duplicated across 20 different derivations?
