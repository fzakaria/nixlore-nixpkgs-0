From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/local-content-share: init module
Date: Thu, 09 Oct 2025 03:10:28 +0000
Message-ID: <426887.rc2415457939@nixpkgs.nixlore.dev>
In-Reply-To: <426887.patch.57e3a806bf40@nixpkgs.nixlore.dev>
References: <426887@nixpkgs.nixlore.dev> <426887.patch.57e3a806bf40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426887#discussion_r2415457939
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/local-content-share.nix b/nixos/modules/services/misc/local-content-share.nix
> @@ -0,0 +1,51 @@
> [...]
> +      default = 8080;
> +      description = "Port on which the service will be available";
> +    };
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Open chosen port";

```suggestion
      description = "Whether to automatically open the specified port in the firewall.";
```
