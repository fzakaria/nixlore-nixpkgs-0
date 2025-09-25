From: "Vortriz" <Vortriz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: packages precompile even after build stage when using `withPackages`
Date: Thu, 25 Sep 2025 12:28:35 +0000
Message-ID: <445298.c3333705123@nixpkgs.nixlore.dev>
In-Reply-To: <445298@nixpkgs.nixlore.dev>
References: <445298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445298#issuecomment-3333705123
X-GitHub-Login: Vortriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I'll close this.

Just one thing; you mentioned in #442651 

> This design also moves us toward a world where a user can provide other inputs to julia.withPackages, such as a Project.toml/Manifest.toml combo or a set of package names with version constraints, which are features that have been requested in the past.

This would really help with the Pluto issue, since then I can provide Pluto with the same Project.toml/Manifest.toml.
