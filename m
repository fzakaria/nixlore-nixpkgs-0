From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] portable generation of configuration files
Date: Fri, 23 Oct 2026 21:46:23 +0000
Message-ID: <577887.rc4364504964@nixpkgs.nixlore.dev>
In-Reply-To: <577887.patch.126525368651@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev> <577887.patch.126525368651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887#discussion_r4364504964
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/config-files.nix b/pkgs/pkgs-lib/config-files.nix
> @@ -0,0 +1,212 @@
> [...]
> +    extraModules = extraFileModules;
> +  };
> +
> +  base =
> +    { config, ... }:
> +    {
> +      options = {
> +        files = lib.mkOption {

so i think polluting arbitrary nixy namespaces with these two options is kind of gross, and maybe that's the kind of thing we might still want some better ideas on
