From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Wed, 01 Jul 2026 00:34:38 +0000
Message-ID: <537239.rc3502577225@nixpkgs.nixlore.dev>
In-Reply-To: <537239.rc3502567157@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.rc3502567157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r3502577225
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
> @@ -0,0 +1,67 @@
> [...]
> +    versionAtLeast
> +    ;
> +in
> +{
> +  meta.maintainers = pkgs.jujutsu.meta.maintainers;
> +
> +  options.programs.jujutsu = {
> +    enable = mkEnableOption "`jujutsu`, a powerful Git-compatible VCS";

I'm not sure what the benefit would be? IIUC those are mainly used when multiple programs/variants would be compatible with the same config file, and AFAIK there's nothing like that for jujutsu.
