From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazykube: init at 0.10.3
Date: Wed, 28 Jan 2026 01:39:29 +0000
Message-ID: <484187.rc2734501771@nixpkgs.nixlore.dev>
In-Reply-To: <484187.patch.6d3d88d53449@nixpkgs.nixlore.dev>
References: <484187@nixpkgs.nixlore.dev> <484187.patch.6d3d88d53449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484187#discussion_r2734501771
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazykube/package.nix b/pkgs/by-name/la/lazykube/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    longDescription = ''
> +      lazykube is a terminal-based UI for Kubernetes that provides an easy way to
> +      browse and manage Kubernetes clusters with mouse and keyboard navigation.
> +    '';
> +    homepage = "https://github.com/TNK-Studio/lazykube";
> +    changelog = "https://github.com/TNK-Studio/lazykube/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

please add yourself as a maintainer or find a willing adopter:
https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer
