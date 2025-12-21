From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 21 Dec 2025 01:29:05 +0000
Message-ID: <472353.rc2637481343@nixpkgs.nixlore.dev>
In-Reply-To: <472353.rc2637445382@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.rc2637445382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637481343
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/server/options.nix b/nixos/modules/services/networking/bore/server/options.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    secretFile = mkOption {
> +      type = nullOr path;
> +      default = null;
> +      description = ''
> +        Optional path to file containing secret for authentication.
> +      '';
> +    };

> Would each of `server-options.nix` and `local-options.nix` have the following?
> ```nix
> imports = [
>   ./common-options.nix
> ];
> ```

Yeah, that's what I meant. 👍
