From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 3.10.7 -> 3.10.9
Date: Sun, 08 Feb 2026 04:00:00 +0000
Message-ID: <484614.rc2778473074@nixpkgs.nixlore.dev>
In-Reply-To: <484614.rc2778329040@nixpkgs.nixlore.dev>
References: <484614@nixpkgs.nixlore.dev> <484614.rc2778329040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484614#discussion_r2778473074
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix

oldAttrs.src is fetchurl, but here fetchzip is used.
