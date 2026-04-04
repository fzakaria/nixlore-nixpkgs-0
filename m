From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.18.4 -> 0.18.6
Date: Sat, 04 Apr 2026 20:24:25 +0000
Message-ID: <506554.rc3036009285@nixpkgs.nixlore.dev>
In-Reply-To: <506554.patch.b81204483361@nixpkgs.nixlore.dev>
References: <506554@nixpkgs.nixlore.dev> <506554.patch.b81204483361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506554#discussion_r3036009285
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -51,13 +51,25 @@ buildGo126Module (finalAttrs: {
> [...]
> +      skippedTests = [
> +        "TestCollectorStartHelpers/nvtop_collector"
> +        "TestApiRoutesAuthentication/GET_/update_-_shouldn't_exist_without_CHECK_UPDATES_env_var"
> +        "TestConfigSyncWithTokens"
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +

https://github.com/user-attachments/assets/adcdebea-2bdb-4229-ae22-58e29d2af6fa
