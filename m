From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: 2.12 -> 2.13
Date: Mon, 11 May 2026 11:28:50 +0000
Message-ID: <508557.c4420257720@nixpkgs.nixlore.dev>
In-Reply-To: <508557@nixpkgs.nixlore.dev>
References: <508557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508557#issuecomment-4420257720
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nvshmem dep is dropped? [NVIDIA/TransformerEngine#2661](https://github.com/NVIDIA/TransformerEngine/pull/2661)

Not entirely. The `NVTE_ENABLE_NVSHMEM` flag still exists and require `libnvshmem` to build.
