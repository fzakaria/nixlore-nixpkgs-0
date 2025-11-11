From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/relase-cuda.nix: drop 'variant' argument
Date: Tue, 11 Nov 2025 15:41:11 +0000
Message-ID: <460680.c3517513731@nixpkgs.nixlore.dev>
In-Reply-To: <460680@nixpkgs.nixlore.dev>
References: <460680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460680#issuecomment-3517513731
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's decide after we do the gpuChecks auto-discovery?
> […](#)
> On November 11, 2025 3:05:32 PM UTC, "nixpkgs-ci[bot]" ***@***.***> wrote: @nixpkgs-ci[bot] requested your review on: [NixOS/nixpkgs#460680](https://github.com/NixOS/nixpkgs/pull/460680) top-level/relase-cuda.nix: drop &#39;variant&#39; argument.

I am working on a big refactor of `release-cuda`, adding the checks and the automatic package jobset.
This PR is a preliminary step to simplify the jobset as much as possible.
