From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Thu, 11 Jun 2026 09:42:02 +0000
Message-ID: <529920.rc3394856812@nixpkgs.nixlore.dev>
In-Reply-To: <529920.rc3391230977@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.rc3391230977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3394856812
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,87 @@
> [...]
> +      __structuredAttrs = true;
> +      strictDeps = true;
> +
> +      ldflags =
> +        ldflags
> +        ++ (
> +          let
> +            versionFlag = "${src.githubBase}/${src.owner}/${src.repo}/version";

Done, I think, I'm always a bit confused about when to use `finaAttrs` and when `prevAttrs`. If I'm not mistaken, in this file, is only for `src` and `version`
