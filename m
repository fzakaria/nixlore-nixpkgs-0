From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bbox: init at 0.6.2; t-rex: drop
Date: Tue, 18 Nov 2025 16:32:08 +0000
Message-ID: <445739.rc2538893311@nixpkgs.nixlore.dev>
In-Reply-To: <445739.rc2526477028@nixpkgs.nixlore.dev>
References: <445739@nixpkgs.nixlore.dev> <445739.rc2526477028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445739#discussion_r2538893311
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bb/bbox/package.nix b/pkgs/by-name/bb/bbox/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  sqlite,
> +  zstd,
> +}:
> +
> +let
> +  # separate components of bbox
> +  # https://www.bbox.earth/#components
> +  components = [

> Default usage should be unaffected since `out` gets all components.

I missed that. But still, I would keep it simple with single output until there is some good reason to add more.
