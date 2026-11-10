From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.tests.cuda-library-samples: build on aarch64-linux
Date: Tue, 10 Nov 2026 06:17:17 +0000
Message-ID: <575529.c6760539994@nixpkgs.nixlore.dev>
In-Reply-To: <575529@nixpkgs.nixlore.dev>
References: <575529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575529#issuecomment-6760539994
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, so I'm misreading the `nix-eval-jobs` output. That said, I do think there is a issue with cuda tests on Jetson.

I've updated the PR to focus on the package that's failing. I don't think all samples still evaluate after this fix but that should be fine in accordance with attribute values can throw during eval.
