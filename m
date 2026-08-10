From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neural-amp-modeler-lv2: refactor
Date: Mon, 10 Aug 2026 21:49:28 +0000
Message-ID: <545062.rc3753654101@nixpkgs.nixlore.dev>
In-Reply-To: <545062.patch.d84a0aa79d8e@nixpkgs.nixlore.dev>
References: <545062@nixpkgs.nixlore.dev> <545062.patch.d84a0aa79d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545062#discussion_r3753654101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix b/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
> @@ -7,24 +7,27 @@
> [...]
>    meta = {
> -    maintainers = [ lib.maintainers.viraptor ];
> +    maintainers = with lib.maintainers; [
> +      viraptor
> +      Deizuu
> +    ];
>      description = "Neural Amp Modeler LV2 plugin implementation";
>      homepage = finalAttrs.src.meta.homepage;

Please write the homepage as a literal string, so that reviewers can easily visit them.
