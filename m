From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Sun, 19 Apr 2026 21:01:33 +0000
Message-ID: <470035.c4276811074@nixpkgs.nixlore.dev>
In-Reply-To: <470035@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#issuecomment-4276811074
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the vet failure and some issues that popped up from rebasing, also squashed all the commits down

All builds pass locally (~~with ccacheStdenv, 'proper' build of all 3 variants would take like 6h or something~~)

@doronbehar I addressed the nits and replaced `pkgsStatic.zstd` with `zstd.override { statice = true; }`. Can you take a look and see if this addresses your issues?
