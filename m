From: "alam00000" <alam00000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Wed, 28 Jan 2026 15:38:18 +0000
Message-ID: <484169.rc2737239152@nixpkgs.nixlore.dev>
In-Reply-To: <484169.rc2735039698@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.rc2735039698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2737239152
X-GitHub-Login: alam00000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,88 @@
> [...]
> +  options.services.bentopdf = {
> +    enable = lib.mkEnableOption "bentopdf Privacy First PDF Toolkit";
> +
> +    package = lib.mkPackageOption pkgs "bentopdf" {
> +      extraDescription = ''
> +        To use the "normal mode" variant of bentopdf, which includes all socials, marketing and explanatory texts, set this option to `pkgs.bentopdf.override { simpleMode = false; }`.
> +      '';
> +    };

First of all I'd love to thank you for your work. It means a lot ❤️ 

As regards to the Simple Mode being enabled, I believe it should be the default for self hosters. I've found most users don't know/don't read enough to know that Bento provides a simple mode that hides most branding. 

The normal mode is mostly used by me and companies that use commercial version of BentoPDF. Hope this helps (:
