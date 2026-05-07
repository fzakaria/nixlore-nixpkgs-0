From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneMath: init at 0.9
Date: Thu, 07 May 2026 22:36:50 +0000
Message-ID: <514640.rc3205084432@nixpkgs.nixlore.dev>
In-Reply-To: <514640.rc3205071076@nixpkgs.nixlore.dev>
References: <514640@nixpkgs.nixlore.dev> <514640.rc3205071076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514640#discussion_r3205084432
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneMath/package.nix b/pkgs/by-name/on/oneMath/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +      libcufft.lib
> +      libcufft.include
> +      libcurand
> +      libcurand.lib
> +      libcurand.include
> +      libcusparse
> +      libcusparse.lib
> +      libcusparse.include

What do you mean by that? As in `map (x: [x x.lib x.include]) [ libcublas libcusolver ... ]` or similar?
