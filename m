From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Thu, 04 Dec 2025 19:23:55 +0000
Message-ID: <467858.rc2590295077@nixpkgs.nixlore.dev>
In-Reply-To: <467858.patch.99a8fbc878a8@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev> <467858.patch.99a8fbc878a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#discussion_r2590295077
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix

call package should populate `framac` automatically

couple lines below `frei0r` is required to prevent infinite recursion (same name for both outer package scope and ocaml scope)
