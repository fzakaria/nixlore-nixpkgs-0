From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] pocket-id: fix CVE-2026-43983, 1.15.0 -> 1.16.0
Date: Wed, 13 May 2026 21:26:29 +0000
Message-ID: <519749.c4445333121@nixpkgs.nixlore.dev>
In-Reply-To: <519749@nixpkgs.nixlore.dev>
References: <519749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519749#issuecomment-4445333121
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin failure looks like is an issue with nix sandboxing (related issue: https://github.com/NixOS/nix/issues/759). I think it's fine for Hydra without sandboxing, or we can just disable tests for darwin. If you know a specific fix, I'm happy to hear it.
