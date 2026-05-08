From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.amd-aiter: init at 0.1.11-post1
Date: Fri, 08 May 2026 00:05:50 +0000
Message-ID: <499014.rc3205359727@nixpkgs.nixlore.dev>
In-Reply-To: <499014.rc3201081731@nixpkgs.nixlore.dev>
References: <499014@nixpkgs.nixlore.dev> <499014.rc3201081731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499014#discussion_r3205359727
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amd-aiter/default.nix b/pkgs/development/python-modules/amd-aiter/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +            print('JIT compile of ${moduleName} finished')
> +            "
> +            touch $out
> +          '';
> +    in
> +    {
> +      jit-module-opus-sort = mkJitTest "opus-sort" "module_moe_sorting_opus";
> +      jit-module-mhc = mkJitTest "mhc" "module_mhc";

Huh, that's not great. I must have forgotten to run the tests before merging, the tests were working in the iteration I linked earlier...

I should be able to take a look some time soon at what went wrong here.
