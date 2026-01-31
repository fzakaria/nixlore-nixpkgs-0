From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchFrom{Forgejo,Codeberg}: init, treewide: fetchFromGitea -> fetchFromCodeberg, docs
Date: Sat, 31 Jan 2026 11:19:11 +0000
Message-ID: <483216.rc2749407670@nixpkgs.nixlore.dev>
In-Reply-To: <483216.rc2748638804@nixpkgs.nixlore.dev>
References: <483216@nixpkgs.nixlore.dev> <483216.rc2748638804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483216#discussion_r2749407670
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchcodeberg/default.nix b/pkgs/build-support/fetchcodeberg/default.nix
> @@ -0,0 +1,3 @@
> +{ lib, fetchFromGitea }:
> +# fetchFromGitea, but domain is set to 'codeberg.org'.
> +lib.makeOverridable ({ ... }@args: fetchFromGitea ({ domain = "codeberg.org"; } // args))

Yeah that seems pretty reasonable.
