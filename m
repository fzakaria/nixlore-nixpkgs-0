From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.modern-colorthief: 0.1.7 -> 0.1.12
Date: Fri, 06 Mar 2026 20:55:35 +0000
Message-ID: <480824.r3905987729@nixpkgs.nixlore.dev>
In-Reply-To: <480824@nixpkgs.nixlore.dev>
References: <480824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480824#pullrequestreview-3905987729
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelog: https://github.com/baseplate-admin/modern_colorthief/releases
Diff: https://github.com/baseplate-admin/modern_colorthief/compare/0.1.7...0.1.12

- PR diff LGTM
- Fixes the build of `python314Packages.modern-colorthief` on `x86_64-linux`
  - Hydra: https://hydra.nixos.org/build/322204668/nixlog/3
  - Tracking: #475732
- Verified basic functionality of the `modern-colorthief` binary on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
