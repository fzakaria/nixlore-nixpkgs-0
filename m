From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omd: 1.3.4 -> 2.0.0.alpha4
Date: Mon, 30 Nov 2026 12:16:10 +0000
Message-ID: <589518.rc4739016461@nixpkgs.nixlore.dev>
In-Reply-To: <589518.rc4737418313@nixpkgs.nixlore.dev>
References: <589518@nixpkgs.nixlore.dev> <589518.rc4737418313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589518#discussion_r4739016461
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix

Done, I removed the dependency to `finalAttrs.version` (I tried to build a `minimalOcamlVersion` set with the version for final attributes, but I had an infinite recursion error even after rebuild, so adding an explicit version argument string like in Wh3 seems a bit better to me.)
