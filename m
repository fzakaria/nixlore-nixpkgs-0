From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 6134 -> 6202
Date: Tue, 19 Aug 2025 10:30:04 +0000
Message-ID: <434947.c3200179335@nixpkgs.nixlore.dev>
In-Reply-To: <434947@nixpkgs.nixlore.dev>
References: <434947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434947#issuecomment-3200179335
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, it seems like `local-ai` also fails to build on the current master branch.

`nix build 'github:nixos/nixpkgs/bc51535#local-ai'` fails with the same error as my nixpkgs-review command did.
