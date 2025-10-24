From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colbert-ai: 0.2.21 -> 0.2.22
Date: Fri, 24 Oct 2025 13:22:14 +0000
Message-ID: <455112.c3443138702@nixpkgs.nixlore.dev>
In-Reply-To: <455112@nixpkgs.nixlore.dev>
References: <455112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455112#issuecomment-3443138702
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure on Python 3.13 is caused by https://github.com/huggingface/transformers/issues/41472. It will be resolved when Python is bumped to 3.13.9 (#452087). Currently in master we still have 3.13.8: https://github.com/NixOS/nixpkgs/blob/994e3e2300d291d778fe6ddd03366619a4c4dbd8/pkgs/development/interpreters/python/default.nix#L23

Marking this PR as ready to review as the breakage is not introduced by this PR, and the failure is already happening in master.
