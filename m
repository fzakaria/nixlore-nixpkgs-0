From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sat, 04 Jul 2026 16:41:19 +0000
Message-ID: <498040.c4883093787@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4883093787
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prerequisite PRs, included in this PR:

rocm stuff (new packages): https://github.com/NixOS/nixpkgs/pull/538426 (note: duplicated between this branch and rebased-on-master PR)
~~xarray for staging-next breakages: https://github.com/NixOS/nixpkgs/pull/538425~~
plotly for staging-next breakages: https://github.com/NixOS/nixpkgs/pull/538423 (note: duplicated between this branch and rebased-on-master PR) - merged, waiting for master=>staging-next sync

prometheus-fastapi-instrumentator is not split yet, only vllm depends on it, and there is a weird test breakage which I'm not sure yet if it can be ignored

https://github.com/user-attachments/assets/7a8c89ee-391c-42fe-a824-457e65839bb8

The PR is currently missing some parts I'm splitting from my larger branch
