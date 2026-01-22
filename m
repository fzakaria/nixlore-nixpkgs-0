From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Thu, 22 Jan 2026 07:06:52 +0000
Message-ID: <470575.rc2715592117@nixpkgs.nixlore.dev>
In-Reply-To: <470575.r3690932967@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.r3690932967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2715592117
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,628 @@
> [...]
> +      monocle and floating layouts. All of the layouts can be applied
> +      dynamically, optimising the environment for the application in use and the
> +      task performed.
> +      Windows are grouped by tags. Each window can be tagged with one or
> +      multiple tags. Selecting certain tags displays all windows with these
> +      tags.
> +    '';
> +  };

```suggestion
```
AFAIK modules should only set `meta.maintainers`.
