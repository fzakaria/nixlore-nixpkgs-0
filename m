From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocb: init at 0.2
Date: Tue, 18 Nov 2025 08:25:00 +0000
Message-ID: <458144.rc2536820744@nixpkgs.nixlore.dev>
In-Reply-To: <458144.patch.9fd7bd516cc4@nixpkgs.nixlore.dev>
References: <458144@nixpkgs.nixlore.dev> <458144.patch.9fd7bd516cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458144#discussion_r2536820744
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocb/default.nix b/pkgs/development/ocaml-modules/ocb/default.nix

From some quick testing I think this could be `buildInputs` since it's only needed for the binary. I guess this might be what @vbgl is trying to tell us.
