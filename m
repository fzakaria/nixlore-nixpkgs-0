From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lavalink: refactor
Date: Fri, 06 Mar 2026 01:35:48 +0000
Message-ID: <483466.rc2893285027@nixpkgs.nixlore.dev>
In-Reply-To: <483466.patch.62c329923a8e@nixpkgs.nixlore.dev>
References: <483466@nixpkgs.nixlore.dev> <483466.patch.62c329923a8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483466#discussion_r2893285027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/lavalink.nix b/nixos/modules/services/audio/lavalink.nix
> @@ -81,111 +173,170 @@ in
> [...]
> +          };
> +
> +          port = mkOption {
> +            type = types.port;
> +            default = 2333;
> +            example = 4567;
> +            description = ''
> +              The port that to bind to.

```suggestion
              The port that lavalink binds to.
```
