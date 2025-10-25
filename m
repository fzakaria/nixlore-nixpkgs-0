From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kap: init at 3.6.0
Date: Sat, 25 Oct 2025 08:26:36 +0000
Message-ID: <454431.rc2462663597@nixpkgs.nixlore.dev>
In-Reply-To: <454431.patch.e5ac18437d64@nixpkgs.nixlore.dev>
References: <454431@nixpkgs.nixlore.dev> <454431.patch.e5ac18437d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454431#discussion_r2462663597
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kap/package.nix b/pkgs/by-name/ka/kap/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  archs = {
> +    x86_64-darwin = {
> +      suffix = "x64";
> +      sha256 = "gIbdEJYxd7h4vccJCB5O+7xxO66stk2WK80IG9C/eA8=";
> +    };
> +    aarch64-darwin = {
> +      suffix = "arm64";
> +      sha256 = "D0tp1f1OxZ2ntuFTciMUyT3CY9srgcDQGR4lY2BHPOM=";

```suggestion
      hash = "D0tp1f1OxZ2ntuFTciMUyT3CY9srgcDQGR4lY2BHPOM=";
```
