From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-avahi-cname: 2.7.0 -> 3.0.0
Date: Mon, 07 Dec 2026 17:29:34 +0000
Message-ID: <598264.rc4829337671@nixpkgs.nixlore.dev>
In-Reply-To: <598264.patch.89e149e394aa@nixpkgs.nixlore.dev>
References: <598264@nixpkgs.nixlore.dev> <598264.patch.89e149e394aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598264#discussion_r4829337671
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-avahi-cname/package.nix b/pkgs/by-name/go/go-avahi-cname/package.nix
> @@ -7,37 +7,35 @@
> [...]
>      description = "Lightweight mDNS publisher of subdomains for your machine";
>      homepage = "https://github.com/grishy/go-avahi-cname";
>      changelog = "https://github.com/grishy/go-avahi-cname/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ sarahec ];
> +    maintainers = with lib.maintainers; [
> +      sarahec
> +      grishy

nit: please keep lists sorted
