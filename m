From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clr-loader: 0.2.7.post0 -> 0.2.10, unbreak
Date: Fri, 13 Feb 2026 18:39:05 +0000
Message-ID: <490187.patch.8fdb8eed3162@nixpkgs.nixlore.dev>
In-Reply-To: <490187@nixpkgs.nixlore.dev>
References: <490187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490187/commits/8fdb8eed31628a06acfbdd1941e719355e64bbc0
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update from 0.2.7.post0 to 0.2.10
- Remove dotnet-8-upgrade.patch (upstream now targets net8.0)
- Remove netfx_loader from build (Windows-only .NET Framework project)
- Move sdk packages to nativeBuildInputs to prevent propagation conflicts
- Disable test_coreclr_properties (Python 3.13 pickling bug)
- Remove broken = true
- Regenerate deps.json
---
[nixlore: this commit changes 51001 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/8fdb8eed31628a06acfbdd1941e719355e64bbc0.patch
