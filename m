From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Fri, 21 Aug 2026 20:22:31 +0000
Message-ID: <501444.rc3833432596@nixpkgs.nixlore.dev>
In-Reply-To: <501444.patch.a5410a3734dc@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev> <501444.patch.a5410a3734dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#discussion_r3833432596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastflix/package.nix b/pkgs/by-name/fa/fastflix/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  # qtWrapperArgs only exists as a shell array, so it has to be appended here
> +  # rather than spliced into makeWrapperArgs (which __structuredAttrs turns
> +  # into a real array, suppressing word splitting and expansion).
> +  preFixup = ''
> +    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
> +  '';
> +
> +  # No tests in upstream

What is with those https://github.com/cdgriffith/FastFlix/tree/master/tests ?
