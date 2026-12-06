From: "ThomShark" <ThomShark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodecode: init at 0.1.22
Date: Sun, 06 Dec 2026 18:04:10 +0000
Message-ID: <594340.c7462156262@nixpkgs.nixlore.dev>
In-Reply-To: <594340@nixpkgs.nixlore.dev>
References: <594340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594340#issuecomment-7462156262
X-GitHub-Login: ThomShark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

Updated to 0.1.22, applied the `changelog` suggestion, and set `__darwinAllowLocalNetworking = true` so `warm.lisp` can bind `127.0.0.1:0` in the Darwin sandbox. Verified with `nixpkgs-review` across `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin` (relaxed + strict sandbox): https://github.com/ThomShark/nixpkgs-review-gha/actions/runs/47681827055
