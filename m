From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cronet-go: 148.0.7778.96-1-unstable-2026-07-12 -> 150.0.7871.63-1
Date: Sat, 08 Aug 2026 03:50:40 +0000
Message-ID: <550267.r4888021193@nixpkgs.nixlore.dev>
In-Reply-To: <550267@nixpkgs.nixlore.dev>
References: <550267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550267#pullrequestreview-4888021193
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The safest approach is to use the same version as specified by the upstream at https://github.com/SagerNet/sing-box/blob/v1.13.16/.github/CRONET_GO_VERSION.

We shouldn't be bumping cronet-go without review upstream changes first, especially since naiveproxy isn't currently tested in `nixosTests.sing-box`.
