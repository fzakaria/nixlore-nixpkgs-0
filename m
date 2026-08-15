From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sure: init nixos module
Date: Sat, 15 Aug 2026 15:42:08 +0000
Message-ID: <532586.rc3789674054@nixpkgs.nixlore.dev>
In-Reply-To: <532586.patch.ab07fe7308c0@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev> <532586.patch.ab07fe7308c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586#discussion_r3789674054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sure.nix b/nixos/modules/services/web-apps/sure.nix
> @@ -0,0 +1,581 @@
> [...]
> +        default = 3000;
> +      };
> +
> +      sidekiqThreads = lib.mkOption {
> +        description = ''
> +          Worker threads used by the Sure Sidekiq service.
> +        '';
> +        type = lib.types.int;

```suggestion
        type = lib.types.ints.positive;
```
