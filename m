From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: require GitHub handle (documentation)
Date: Wed, 27 Aug 2025 13:13:26 +0000
Message-ID: <437469.rc2303895710@nixpkgs.nixlore.dev>
In-Reply-To: <437469.patch.c09d16c0a1dc@nixpkgs.nixlore.dev>
References: <437469@nixpkgs.nixlore.dev> <437469.patch.c09d16c0a1dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437469#discussion_r2303895710
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -21,16 +20,16 @@
> [...]
> 
> -   Specifying a GitHub account ensures that you automatically:
> -   - get invited to the @NixOS/nixpkgs-maintainers team ;
> -   - once you are part of the @NixOS org, OfBorg will request you review
> -     pull requests that modify a package for which you are a maintainer.
> +   Specifying a GitHub account is required, because:
> +   - you will get invited to the @NixOS/nixpkgs-maintainers team ;
> +   - once you are part of the @NixOS org, you can be requested for review ;

Nit, but since we’re touching these lines anyway can we fix the orthographically dubious space before the semicolons?
