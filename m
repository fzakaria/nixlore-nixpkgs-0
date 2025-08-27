From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: require GitHub handle (documentation)
Date: Wed, 27 Aug 2025 14:56:50 +0000
Message-ID: <437469.rc2304229898@nixpkgs.nixlore.dev>
In-Reply-To: <437469.patch.c09d16c0a1dc@nixpkgs.nixlore.dev>
References: <437469@nixpkgs.nixlore.dev> <437469.patch.c09d16c0a1dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437469#discussion_r2304229898
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -21,16 +20,16 @@
> [...]
> -   - once you are part of the @NixOS org, OfBorg will request you review
> -     pull requests that modify a package for which you are a maintainer.
> +   Specifying a GitHub account is required, because:
> +   - you will get invited to the @NixOS/nixpkgs-maintainers team;
> +   - once you are part of the @NixOS org, you can be requested for review;
> +   - once you can be requested for review, CI will request you review pull requests that modify a package for which you are a maintainer.
> 
>     `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.

Should we... enforce this? Maybe another can of worms.
