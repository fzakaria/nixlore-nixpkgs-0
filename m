From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Mon, 22 Jun 2026 21:59:30 +0000
Message-ID: <529920.rc3455684624@nixpkgs.nixlore.dev>
In-Reply-To: <529920.rc3383192166@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.rc3383192166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3455684624
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,74 @@
> [...]
> +      apiVersion ? "x5.0",
> +      ...
> +    }@prevAttrs:
> +    let
> +      src = finalAttrs.src;
> +      _ = lib.assertMsg (
> +        src ? repo && src ? owner && src ? githubBase
> +      ) "mk-packer-plugin: fetchFromGitHub is currently the only supported fetcher";

@jlesquembre can you add this explanation as a comment in the code?
