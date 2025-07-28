From: "3442" <3442@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rv8: init at 0-unstable-2018-09-22
Date: Mon, 28 Jul 2025 20:50:16 +0000
Message-ID: <429161.rc2237839668@nixpkgs.nixlore.dev>
In-Reply-To: <429161.rc2237718207@nixpkgs.nixlore.dev>
References: <429161@nixpkgs.nixlore.dev> <429161.rc2237718207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429161#discussion_r2237839668
X-GitHub-Login: 3442
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rv/rv8/package.nix b/pkgs/by-name/rv/rv8/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "rv8";
> +    rev = "834259098a5c182874aac97d82a164d144244e1a";
> +    hash = "sha256-I1lMKxfu+04Ap9WNjr8S1FLcUpQ3pVlTu61L/LFFGJ0=";
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [
> +    ./rv8-include-limits.patch

I have added an explanation for the patch
