From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] brlcad: 7.38.2 -> 7.42.2
Date: Mon, 01 Jun 2026 05:33:00 +0000
Message-ID: <515775.c4589824924@nixpkgs.nixlore.dev>
In-Reply-To: <515775@nixpkgs.nixlore.dev>
References: <515775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515775#issuecomment-4589824924
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, `brlcad` hasn't succeeded once on Hydra since the end of 2024 (!)
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.brlcad.x86_64-linux/all

Maybe we should add `meta.hydraPlatforms = [ ];` to avoid the build which is bound to fail &ndash; at least until there's some chance.
