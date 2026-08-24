From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corteza: 2024.9.2 -> 2024.9.9
Date: Mon, 24 Aug 2026 13:53:11 +0000
Message-ID: <555051.rc3844094503@nixpkgs.nixlore.dev>
In-Reply-To: <555051.rc3843350806@nixpkgs.nixlore.dev>
References: <555051@nixpkgs.nixlore.dev> <555051.rc3843350806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555051#discussion_r3844094503
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corteza/package.nix b/pkgs/by-name/co/corteza/package.nix
> @@ -4,18 +4,26 @@
> [...]
> +      repo = "corteza";
> +      tag = version;
> +      hash = "sha256-r6/z5yplkT2d1iEhA4S29C1LcbdEJQiOWr0JRP5Pvb0=";
> +    };
> +    patches = [
> +      # Replace this with https://github.com/cortezaproject/corteza/pull/2343
> +      # when/if it gets merged
> +      ./CVE-2026-6093.patch

It's fetchpatch-ing now
