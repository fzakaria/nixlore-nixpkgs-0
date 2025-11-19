From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-image-renderer: 4.0.14 -> 5.0.10
Date: Wed, 19 Nov 2025 23:36:41 +0000
Message-ID: <461983.rc2543881611@nixpkgs.nixlore.dev>
In-Reply-To: <461983.patch.3e45e1b388e5@nixpkgs.nixlore.dev>
References: <461983@nixpkgs.nixlore.dev> <461983.patch.3e45e1b388e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461983#discussion_r2543881611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-image-renderer.nix b/nixos/modules/services/monitoring/grafana-image-renderer.nix
> @@ -2,97 +2,178 @@
> [...]
> +          )
> +          (lib.mkRemovedOptionModule
> +            [
> +              "rendering"
> +              "mode"
> +            ]
> +            ''
> +              This option is obsolete and doesn't have any effect!

```suggestion
              This option is obsolete
```
"doesn't have any effect" reads like this can be ignored but this is a hard error and prevents you from evaluating your config.
