From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow using `security.dhparams` via `sslDhparam = true`
Date: Fri, 13 Mar 2026 21:07:07 +0000
Message-ID: <452972.c4057991717@nixpkgs.nixlore.dev>
In-Reply-To: <452972@nixpkgs.nixlore.dev>
References: <452972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452972#issuecomment-4057991717
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone else runs into this, this seems to cause an infinite recursion when used in a NixOS module that uses mixins-nginx from srvos:

https://github.com/nix-community/srvos/commit/f3f0277b1dee1bfd058c5b8b98cb25558d95f03f
