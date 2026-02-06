From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Fri, 06 Feb 2026 22:23:27 +0000
Message-ID: <485453.rc2776257746@nixpkgs.nixlore.dev>
In-Reply-To: <485453.rc2766803121@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.rc2766803121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2776257746
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      importedModule = import module { inherit lib; };
> +    in
> +    mkContractFunctions {
> +      inherit (importedModule) mkConsumerOptions mkProviderOptions;
> +    }
> +    // {
> +      inherit (importedModule) description behaviorTest;
> +    };

See [my other review](https://github.com/NixOS/nixpkgs/pull/485453#pullrequestreview-3765305183) for a partial fix.
