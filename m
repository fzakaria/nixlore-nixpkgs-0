From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.chrony: new option `keyFile`
Date: Fri, 28 Aug 2026 12:13:24 +0000
Message-ID: <548902.rc3880473438@nixpkgs.nixlore.dev>
In-Reply-To: <548902.rc3832244606@nixpkgs.nixlore.dev>
References: <548902@nixpkgs.nixlore.dev> <548902.rc3832244606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548902#discussion_r3880473438
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -152,6 +151,26 @@ in
>          '';
>        };
>  
> +      keyFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;

I was under the impression that the file was generated somewhere, but if it's just an empty file created by tmpfiles, then it's probably fine :)

Release notes are located at `nixos/doc/manual/release-notes/rl-2611.section.md`
