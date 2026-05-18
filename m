From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama-rocm: `bench` executable segfaults.
Date: Mon, 18 May 2026 18:23:23 +0000
Message-ID: <470179.c4480635559@nixpkgs.nixlore.dev>
In-Reply-To: <470179@nixpkgs.nixlore.dev>
References: <470179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470179#issuecomment-4480635559
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure ROCM is supported on your GPU? From my experience with "AMD Ryzen 5 4600H / AMD Radeon Vega Series" laptop, even though this GPU is technically not supported, some ROCM things occasionally work on it. Until they don't, and then they fail in spectacular ways.

I might be wrong though
