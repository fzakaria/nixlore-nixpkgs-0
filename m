From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: reenable Hydra build
Date: Fri, 05 Jun 2026 09:33:43 +0000
Message-ID: <528135.c4630112051@nixpkgs.nixlore.dev>
In-Reply-To: <528135@nixpkgs.nixlore.dev>
References: <528135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528135#issuecomment-4630112051
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume the reason it's been restricted to hydra-built packages is that it actually downloads builds and scans their `$out/bin`? For non-cached packages, it'd have to rely on `meta.mainProgram` alone, meaning it wouldn't index secondary executables.

almost: the binary cache exposes the packages' content in a queriable way (JSON probably), with paths and sizes. if it's not cached, `nix-index` can't query it
