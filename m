From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] libftdi, ode, coin3d, iconConvTools, libossp_uuid, txt2man, freeipmi, libosmocore, libsixel, gccmakedep, freealut, uwimap, freetds, librdf_redland, librdf_rasqal, netsurf-buildsystem, mecab, iverilog: enable strictDeps and structuredAttrs
Date: Mon, 07 Dec 2026 06:59:36 +0000
Message-ID: <598343.c7474470014@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343#issuecomment-7474470014
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The three failures are from the slurm 26.11 bump (#592719), not this PR.  nix-scheduler-hook and pyslurm fail on Hydra too since Dec 2: https://hydra.nixos.org/build/355961458, https://hydra.nixos.org/build/355961734.  Fix for nix-scheduler-hook: #598637.  pyslurm has no slurm 26.11 support upstream yet, so #598633 marks it broken until then.
