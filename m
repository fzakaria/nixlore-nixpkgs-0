From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: 1.11.0 -> 1.15.0
Date: Wed, 15 Apr 2026 18:24:08 +0000
Message-ID: <510296.rc3088556200@nixpkgs.nixlore.dev>
In-Reply-To: <510296.patch.f983beed685b@nixpkgs.nixlore.dev>
References: <510296@nixpkgs.nixlore.dev> <510296.patch.f983beed685b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510296#discussion_r3088556200
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
> @@ -1,58 +1,40 @@
> [...]
> +  # Only build the revive package at the root.
> +  subPackages = [ "." ];
>  
>    ldflags = [
>      "-s"
> -    "-w"
> -    "-X github.com/mgechev/revive/cli.version=${finalAttrs.version}"
> +    "-w" # Best practise for removing debugging information in a production environment.

Typo in the comment: "Best practise" should be "Best practice" (noun).
