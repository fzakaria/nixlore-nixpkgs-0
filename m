From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: gate libcpuid/libseccomp to what was linked
Date: Sun, 26 Jul 2026 16:53:32 +0000
Message-ID: <539280.rc3652969007@nixpkgs.nixlore.dev>
In-Reply-To: <539280.rc3624595601@nixpkgs.nixlore.dev>
References: <539280@nixpkgs.nixlore.dev> <539280.rc3624595601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539280#discussion_r3652969007
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -226,6 +227,10 @@ lib.makeExtensible (
>            inherit src;
>            hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
>          };
> +
> +        patches = [
> +          ./gate-pkgconfig-optional-deps-2.95.patch

Ah nice! So, since Lix's policy forbids AI contributions, I'm assuming this means someone else independently made this fix without seeing my PR? That is serendipitous :)

I'm not at my desk right now but I'll rewrite this PR to point at those once I'm back.
