From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashlane-cli: init at 6.2636.0
Date: Fri, 04 Sep 2026 23:52:29 +0000
Message-ID: <560008.rc3938638321@nixpkgs.nixlore.dev>
In-Reply-To: <560008.patch.3748c4f8cc55@nixpkgs.nixlore.dev>
References: <560008@nixpkgs.nixlore.dev> <560008.patch.3748c4f8cc55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560008#discussion_r3938638321
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashlane-cli/package.nix b/pkgs/by-name/da/dashlane-cli/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    yarn-berry
> +    (yarn-berry.yarnBerryConfigHook.override { nodejs = nodejs_22; })
> +  ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  env = {
> +    COMMIT_HASH = "5c812931d8db0ff6dcc3a2b7e1f90d5dac1a527b";

is this arbitrary variable required? It is something that would require manual updates and is potentially redundant right out of the gate
