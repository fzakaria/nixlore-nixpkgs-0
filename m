From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: 0.24.2 -> 0.25.0
Date: Sun, 15 Mar 2026 07:34:16 +0000
Message-ID: <499679.c4062473917@nixpkgs.nixlore.dev>
In-Reply-To: <499679@nixpkgs.nixlore.dev>
References: <499679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499679#issuecomment-4062473917
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nft_trans_alloc_gfp` was probably renamed between linux 6.12 and 6.18. I'll open a PR with a test for BTF that is less likely to break on kernel changes.
