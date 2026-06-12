From: "lukas-sgx" <lukas-sgx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zen-browser: init at 1.19.5b
Date: Fri, 12 Jun 2026 23:20:48 +0000
Message-ID: <530731.c4696394930@nixpkgs.nixlore.dev>
In-Reply-To: <530731@nixpkgs.nixlore.dev>
References: <530731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530731#issuecomment-4696394930
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the context @dtomvan ! This PR is a clean rebase of #496647 by @Hythera (who closed their PR in favor of this one), resolving the merge conflicts. The approach already avoided Surfer entirely by handling all patching natively in Nix's postPatch, so the git/sandbox issue that blocked #363992 doesn't apply here.
Regarding the security cadence concern, it seems like upstream has addressed this — as noted in [#363992 (comment)](https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-2960823772).
