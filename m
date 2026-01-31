From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchFrom{Forgejo,Codeberg}: init, treewide: fetchFromGitea -> fetchFromCodeberg, docs
Date: Sat, 31 Jan 2026 01:04:37 +0000
Message-ID: <483216.rc2748620588@nixpkgs.nixlore.dev>
In-Reply-To: <483216.patch.dcc52f012439@nixpkgs.nixlore.dev>
References: <483216@nixpkgs.nixlore.dev> <483216.patch.dcc52f012439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483216#discussion_r2748620588
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchcodeberg/default.nix b/pkgs/build-support/fetchcodeberg/default.nix
> @@ -0,0 +1,3 @@
> +{ lib, fetchFromGitea }:
> +# fetchFromGitea, but domain is set to 'codeberg.org'.

This comment doesn't add new information, I think it should be removed.
