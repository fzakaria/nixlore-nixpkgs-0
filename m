From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Sun, 10 May 2026 22:49:37 +0000
Message-ID: <515614.r4260023074@nixpkgs.nixlore.dev>
In-Reply-To: <515614@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#pullrequestreview-4260023074
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey @philocalyst thank you for reverting back to attempt to fix the "none required" issue. Unfortunately, this current `pthread-darwin.patch` does not actually work: `nix-build -A appstream` still fails, and if you run `nix-build -A libfyaml.dev && cat result-dev/lib/pkgconfig/libfyaml.pc`, you can see that the "none required" is still there. Can you please fix it and test your fix before pushing?
