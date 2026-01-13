From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kyverno-chainsaw: 0.2.13 -> 0.2.14
Date: Tue, 13 Jan 2026 14:39:23 +0000
Message-ID: <468922.c3744708403@nixpkgs.nixlore.dev>
In-Reply-To: <468922@nixpkgs.nixlore.dev>
References: <468922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468922#issuecomment-3744708403
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason I'm getting `sha256-wHwjcpcum3ByBGYUxJ38Qi0RliQUmAIBYmE7t3gEonI=` for the `src.hash` so this fails to build locally against [5912c17](https://github.com/NixOS/nixpkgs/commit/5912c1772a44e31bf1c63c0390b90501e5026886), for example.

Walking through the upstream commit history and [GitHub actions](https://github.com/kyverno/chainsaw/actions/workflows/release.yaml), tag v0.2.14 briefly pointed to a build that release ci [failed](https://github.com/kyverno/chainsaw/actions/runs/19959361020), hence the hash mismatch.
