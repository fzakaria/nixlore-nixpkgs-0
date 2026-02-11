From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alt-ergo-free: 2.4.3 and ocamlPackages.ocplib-simplex: 0.4.1
Date: Wed, 11 Feb 2026 18:10:39 +0000
Message-ID: <488760.rc2794743868@nixpkgs.nixlore.dev>
In-Reply-To: <488760.patch.a01950e1c6a6@nixpkgs.nixlore.dev>
References: <488760@nixpkgs.nixlore.dev> <488760.patch.a01950e1c6a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488760#discussion_r2794743868
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-ergo-free/package.nix b/pkgs/by-name/al/alt-ergo-free/package.nix

This should also go to the following directory `pkgs/development/ocaml-modules/` and have a similar shape like the other package recipes there. I.e. the package-funciton should take the ocaml libraries as arguments instead of `ocamlPackages`
