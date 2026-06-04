From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snakemake-storage-plugin-xrootd: disable tests on darwin
Date: Thu, 04 Jun 2026 22:33:35 +0000
Message-ID: <528152.c4626596201@nixpkgs.nixlore.dev>
In-Reply-To: <528152@nixpkgs.nixlore.dev>
References: <528152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528152#issuecomment-4626596201
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails with a relaxed sandbox, works with `sandbox=false`. (aarch64-darwin)

Thanks for testing. It's weird that I couldn't get it to work, even with the sandbox disabled... Anyway, let's merge it for Hydra.
