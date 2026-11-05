From: "Naved124" <Naved124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: 2.6.4 -> 2.6.5
Date: Thu, 05 Nov 2026 15:39:06 +0000
Message-ID: <583604.r5787634758@nixpkgs.nixlore.dev>
In-Reply-To: <583604@nixpkgs.nixlore.dev>
References: <583604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583604#pullrequestreview-5787634758
X-GitHub-Login: Naved124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff only bumps version, cargoHash and hash with the same upstream and tag format. Version 2.6.5 changelog is patch-only: new nursery rules, off by default, nothing breaking. Built locally on linux-x86_64 with the sandbox on : biome, commafeed and vscode-extensions.biomejs.biome and the checkPhase tests passed. biome --version shows 2.6.5 and formatting a simple file works properly. Vs code extension was tested wired to the new biome binary and the commafeed server boots properly

## nixpkgs-review result

Generated using [nixpkgs-review](https://github.com/Mic92/nixpkgs-review).

Command: nixpkgs-review pr 583604
Commit: ff512527cb35b966773ef33c559fd3ce2a3cf526

---
### x86_64-linux

  ✅ 3 packages built:

- biome
- vscode-extensions.biomejs.biome
- commafeed

Reviewed-by: Naved124 <Naved124@users.noreply.github.com>
