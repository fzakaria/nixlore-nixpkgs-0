From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 23 Oct 2025 20:11:03 +0000
Message-ID: <440052.rc2457120375@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2457120375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/web.nix b/nixos/modules/services/continuous-integration/concourse/web.nix
> @@ -0,0 +1,229 @@
> [...]
> +    network = {
> +      peerAddress = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;
> +        description = "Address to reach this `web` node from another `web` node";
> +      };
> +      bindPort = lib.mkOption {
> +        type = lib.types.int;

```suggestion
        type = lib.types.port;
```
