From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.openrazer: 3.12.2 -> 3.12.3
Date: Mon, 25 May 2026 21:01:29 +0000
Message-ID: <524105.r4358748768@nixpkgs.nixlore.dev>
In-Reply-To: <524105@nixpkgs.nixlore.dev>
References: <524105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524105#pullrequestreview-4358748768
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Change is acceptable for the release
- This fixes the build of the openrazer driver with Linux 6.18.33 and 7.0.10
- Verified that all of `linuxKernel.packages.linux_{6_18,7_0}.openrazer` build on `x86_64-linux`

Hydra (6.18): https://hydra.nixos.org/build/329811540
Hydra (7.0): https://hydra.nixos.org/build/329811986
ZHF: https://github.com/NixOS/nixpkgs/issues/516381

Reviewed-by: thunze <thunze@users.noreply.github.com>
