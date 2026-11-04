From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvs: cite the merged upstream fix for the CUDA error patch
Date: Wed, 04 Nov 2026 09:02:26 +0000
Message-ID: <582875.r5765879124@nixpkgs.nixlore.dev>
In-Reply-To: <582875@nixpkgs.nixlore.dev>
References: <582875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582875#pullrequestreview-5765879124
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend stopping vendoring the patch and using `fetchpatch` instead, since the commit is merged upstream and is self-explanatory.
