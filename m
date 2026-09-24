From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hylafax: Refine descriptions for Hylafax options
Date: Thu, 24 Sep 2026 17:43:52 +0000
Message-ID: <565913.rc4096650690@nixpkgs.nixlore.dev>
In-Reply-To: <565913.patch.f8a5dde82e44@nixpkgs.nixlore.dev>
References: <565913@nixpkgs.nixlore.dev> <565913.patch.f8a5dde82e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565913#discussion_r4096650690
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
> @@ -337,7 +336,7 @@ in
>      };
>  
>      faxqclean.enable.spoolInit = mkEnableOption ''
> -      purging old files from the spooling area with
> +      Purges old files from the spooling area with

This, again, *is* a `mkEnableOption`, so it should not be capitalized; see my comment above on `faxcron.enable.spoolInit` above.
