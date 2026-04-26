From: "brett" <brett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmtrust: init at 0.1.0
Date: Sun, 26 Apr 2026 02:17:59 +0000
Message-ID: <510650.rc3142868143@nixpkgs.nixlore.dev>
In-Reply-To: <510650.rc3139448599@nixpkgs.nixlore.dev>
References: <510650@nixpkgs.nixlore.dev> <510650.rc3139448599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510650#discussion_r3142868143
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nmtrust.nix b/nixos/modules/services/networking/nmtrust.nix
> @@ -0,0 +1,385 @@
> [...]
> +        ;;
> +    esac
> +  '';
> +
> +in
> +{
> +
> +  meta.maintainers = [ lib.maintainers.brett ];

corrected
