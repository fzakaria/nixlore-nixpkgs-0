From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libxml2: 2.14.6 -> 2.15.0
Date: Fri, 03 Oct 2025 21:03:44 +0000
Message-ID: <444599.rc2403344284@nixpkgs.nixlore.dev>
In-Reply-To: <444599.rc2403239265@nixpkgs.nixlore.dev>
References: <444599@nixpkgs.nixlore.dev> <444599.rc2403239265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444599#discussion_r2403344284
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lxml/default.nix b/pkgs/development/python-modules/lxml/default.nix

`pythonSupport` is force-enabled for the python package:
https://github.com/NixOS/nixpkgs/blob/deff17b7b414e449d138598b616643f5ef072b3d/pkgs/top-level/python-packages.nix#L8408-L8414
