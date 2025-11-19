From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsshub: fix __dirname not defined and change maintainer; 0-unstable-2025-05-31 -> 0-unstable-2025-11-28
Date: Wed, 19 Nov 2025 21:11:28 +0000
Message-ID: <463265.c3554649335@nixpkgs.nixlore.dev>
In-Reply-To: <463265@nixpkgs.nixlore.dev>
References: <463265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463265#issuecomment-3554649335
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to build locally on a aarch64-linux machine and failed. I guess this is related to https://github.com/rollup/rollup/issues/6047 as `tsdown` is currently [using the affected version](https://github.com/rolldown/tsdown/blob/e177a66888f21a4c045967fdf4fa5483b986c812/pnpm-lock.yaml#L1130). It's fixed in rollup 4.46.3+. So unfortunately we will have to wait until upstream bump their dependencies. 

GitHub Action seems to pass as it might be running on a more recent machine. I'm not sure what will be the case on Hydra. This should not block merge though. If Hydra build success, everyone could enjoy the cache happily without worrying too much about the build time crush :0
