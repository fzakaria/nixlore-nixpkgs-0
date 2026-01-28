From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xmlm: set pname instead of name
Date: Wed, 28 Jan 2026 09:54:59 +0000
Message-ID: <484539.rc2735813022@nixpkgs.nixlore.dev>
In-Reply-To: <484539.patch.9a9b815e3074@nixpkgs.nixlore.dev>
References: <484539@nixpkgs.nixlore.dev> <484539.patch.9a9b815e3074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484539#discussion_r2735813022
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/xmlm/default.nix b/pkgs/development/ocaml-modules/xmlm/default.nix

You may want to remove the `meta.broken` attribute.
