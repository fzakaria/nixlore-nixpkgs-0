From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: re-export missing builtins in lib
Date: Tue, 30 Jun 2026 03:17:53 +0000
Message-ID: <482743.c4839548264@nixpkgs.nixlore.dev>
In-Reply-To: <482743@nixpkgs.nixlore.dev>
References: <482743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482743#issuecomment-4839548264
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/blob/ff10f93605998ac9d8f14d92817188cf68b5bf4f/lib/minfeatures.nix, we don’t require `convertHash` – we at least nominally even support Nix versions that don’t have it. So it’s probably not ideal to re‐export it from `lib`, yeah.
