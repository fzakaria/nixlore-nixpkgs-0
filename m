From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaml-cpp: 0.8.0 -> 0.9.0
Date: Sat, 14 Feb 2026 17:31:34 +0000
Message-ID: <490173.c3902215442@nixpkgs.nixlore.dev>
In-Reply-To: <490173@nixpkgs.nixlore.dev>
References: <490173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490173#issuecomment-3902215442
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know, which packages are the offending ones?

Been stuck building this for a good while now:

https://github.com/NixOS/nixpkgs/blob/a23fb8529dae5f1367e18b38b916f7f40e78624b/pkgs/development/rocm-modules/composable_kernel/default.nix#L62-L68

Can't tell what's depending on it (ROCm stuff?) though, the graphs in nix-output-monitor are messed up when using Lix…
