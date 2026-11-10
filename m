From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weave: add libgit2 to buildInputs
Date: Tue, 10 Nov 2026 05:10:37 +0000
Message-ID: <585655.r5837069360@nixpkgs.nixlore.dev>
In-Reply-To: <585655@nixpkgs.nixlore.dev>
References: <585655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585655#pullrequestreview-5837069360
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested locally with `nixpkgs-review pr 585655` on x86_64-linux: weave builds, all tests and `versionCheckHook` pass.

System `libgit2` 1.9.7 matches the `libgit2 >= 1.9.7, < 1.10.0` range required by `libgit2-sys 0.18.8+1.9.7`, and the resulting binaries gain no runtime dependency on it (build-time only).

Fix follows the documented workflow in #537108: `pkg-config` already in `nativeBuildInputs`, library added to `buildInputs`. LGTM.

Reviewed-by: silicalet <silicalet@users.noreply.github.com>
