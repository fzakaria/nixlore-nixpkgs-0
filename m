From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/reaction: init
Date: Mon, 15 Dec 2025 08:27:11 +0000
Message-ID: <468019.rc2618448168@nixpkgs.nixlore.dev>
In-Reply-To: <468019.patch.10c4b77c91b5@nixpkgs.nixlore.dev>
References: <468019@nixpkgs.nixlore.dev> <468019.patch.10c4b77c91b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468019#discussion_r2618448168
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
> @@ -0,0 +1,195 @@
> [...]
> +      );
> +    };
> +
> +    stopForFirewall = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to stop reaction when reloading the firewall

```suggestion
        Whether to stop reaction when reloading the firewall.
```
