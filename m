From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] R: 4.5.1 -> 4.5.2; rPackages: CRAN and BioC update
Date: Sun, 02 Nov 2025 20:08:54 +0000
Message-ID: <457385.c3478240318@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385#issuecomment-3478240318
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where do you see that BiocManager complains about the version? For me:
```
R version 4.5.2 (2025-10-31) -- "[Not] Part in a Rumble"
Platform: x86_64-pc-linux-gnu (64-bit)

[ins] r$> library(BiocManager)
Bioconductor version 3.22 (BiocManager 1.30.26), R 4.5.2 (2025-10-31)

[ins] r$> BiocManager::version() 
[1] ‘3.22’

[ins] r$> BiocManager::valid()
[1] TRUE
```
