From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Mon, 19 Oct 2026 03:11:58 +0000
Message-ID: <498033.c6258826121@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-6258826121
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased onto master and limited this to .NET 10/11. Supporting .NET 8/9 needs separate catalogs or SDK restrictions because their source/binary manifests differ, and both releases reach end of support on November 10th anyway.

The generator now uses the SDK's own manifest resolver and preserves existing workload data if required packs are missing or SDK manifests disagree.
