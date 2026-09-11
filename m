From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headplane: add server.proxy_auth option
Date: Fri, 11 Sep 2026 12:51:15 +0000
Message-ID: <558042.rc3989279044@nixpkgs.nixlore.dev>
In-Reply-To: <558042.patch.14d7d8501c04@nixpkgs.nixlore.dev>
References: <558042@nixpkgs.nixlore.dev> <558042.patch.14d7d8501c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558042#discussion_r3989279044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -120,6 +120,97 @@ in
> [...]
> +                            instead of logging in through Headplane directly. Identity
> +                            headers are only trusted on requests whose client IP matches
> +                            `allowed_cidrs`; all Headscale API calls then use
> +                            `headscale.api_key_path`
> +                          ''
> +                          // {
> +                            default = false;
> +                          };

```suggestion
                          '';
```
that is the default already
