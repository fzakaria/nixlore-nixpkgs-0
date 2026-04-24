From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmtrust: init at 0.1.0
Date: Fri, 24 Apr 2026 17:55:01 +0000
Message-ID: <510650.rc3139448599@nixpkgs.nixlore.dev>
In-Reply-To: <510650.patch.e270fda6b02e@nixpkgs.nixlore.dev>
References: <510650@nixpkgs.nixlore.dev> <510650.patch.e270fda6b02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510650#discussion_r3139448599
X-GitHub-Login: Uzlkav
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

`meta` block usually goes at the bottom
