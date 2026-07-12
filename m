From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch: make overriding cudaPackages easier
Date: Sun, 12 Jul 2026 12:45:10 +0000
Message-ID: <540915.c4951223221@nixpkgs.nixlore.dev>
In-Reply-To: <540915@nixpkgs.nixlore.dev>
References: <540915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540915#issuecomment-4951223221
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.torchaudio` still pulls in cuda 12.9 packages as it depends on `python3Packages.torchcodec` which does not yet take cudaPackages from torch.
