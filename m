From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: 2.26.2 -> 2.27.6
Date: Sat, 26 Jul 2025 09:24:41 +0000
Message-ID: <427804.c3121559372@nixpkgs.nixlore.dev>
In-Reply-To: <427804@nixpkgs.nixlore.dev>
References: <427804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427804#issuecomment-3121559372
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would expect an OOM - with 16 threads I needed > 64gb of ram at peak.

Yes, that was it. Lowering the core count made it work!
