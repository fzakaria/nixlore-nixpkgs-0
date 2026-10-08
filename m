From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rauthy: 0.36.2 -> 0.37.1
Date: Thu, 08 Oct 2026 20:54:42 +0000
Message-ID: <562580.c6068871392@nixpkgs.nixlore.dev>
In-Reply-To: <562580@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580#issuecomment-6068871392
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angelodlfrtr @ungeskriptet, this release update is ready for review. [Run 37810486054](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37810486054) built Rauthy at `43f4b34b41505a65ee09cafc5c813ccc5c2cdf07` on x86_64-linux, aarch64-linux and aarch64-darwin, with no failed packages and published cache outputs. The release-source FIDO dataset prerequisite is now prepared offline from a hash-pinned blob.

Could you review the package and reconsider the [obsolete manual-file-edit review](https://github.com/NixOS/nixpkgs/pull/562580#pullrequestreview-5186429942)? The current proposal changes only the package, and the manual-file-edit check passes. The native reviewer-request operation denied my author permissions, so I am asking here. Current full-candidate Codex review remains pending; the build results do not claim code-review approval.
