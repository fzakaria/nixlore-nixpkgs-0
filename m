From: "IMbackK" <IMbackK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Wed, 27 Aug 2025 09:29:56 +0000
Message-ID: <427944.c3227469709@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3227469709
X-GitHub-Login: IMbackK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the info! Will swap the default target list not to use -generic for gfx9.

you can compile for gfx9-generic and gfx906, comgr should choose the gfx906 binary object on gfx906 and the generic target on all other gfx9 gpus other than gfx908/a/42. gfx9-generic is equivalent in code generation to gfx900 with the upside of not needing the override to run on the vega apus.
