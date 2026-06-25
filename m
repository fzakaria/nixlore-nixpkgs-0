From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 16:17:27 +0000
Message-ID: <535307.rc3475921582@nixpkgs.nixlore.dev>
In-Reply-To: <535307.patch.026e7e0afc5c@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.patch.026e7e0afc5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3475921582
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freescout.nix b/nixos/modules/services/web-apps/freescout.nix
> @@ -0,0 +1,494 @@
> [...]
> +    domain = mkOption {
> +      type = types.str;
> +      description = "Domain the freescout installation will run under";
> +      example = "support.mydomain.net";
> +    };
> +
> +    settings = mkOption {
> +      # type = with types; attrsOf [ string path int bool (attrsOf string) ];

```suggestion
```
