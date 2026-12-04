From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: fix pkg-config detection when cross-compiling
Date: Fri, 04 Dec 2026 17:25:46 +0000
Message-ID: <572641.c7418926250@nixpkgs.nixlore.dev>
In-Reply-To: <572641@nixpkgs.nixlore.dev>
References: <572641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572641#issuecomment-7418926250
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand msteveb's feedback to mean adding an additional branch, if `PKG_CONFIG_PATH` is already set then don't execute the bulk of this `proc pkg-config-init` function.

I think that approach would work fine, but I still think that this patch is correct and is significantly simpler.
