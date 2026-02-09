From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfakexinerama: rename from libfakeXinerama
Date: Mon, 09 Feb 2026 02:45:12 +0000
Message-ID: <488483.c3868989302@nixpkgs.nixlore.dev>
In-Reply-To: <488483@nixpkgs.nixlore.dev>
References: <488483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488483#issuecomment-3868989302
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the xpraWithNvenc build failure is unrelated.
However when trying to reproduce the failure outside of `nixpkgs-review` i ran into
`cuda12.8-cuda_cudart-12.8.90` failing instead, which may be #472447.
