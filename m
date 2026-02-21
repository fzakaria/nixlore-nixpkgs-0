From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onepassword-sdk: init at 0.4.1b1
Date: Sat, 21 Feb 2026 09:02:09 +0000
Message-ID: <492333.rc2836001001@nixpkgs.nixlore.dev>
In-Reply-To: <492333.patch.2b2f3872caaf@nixpkgs.nixlore.dev>
References: <492333@nixpkgs.nixlore.dev> <492333.patch.2b2f3872caaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492333#discussion_r2836001001
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onepassword-sdk/default.nix b/pkgs/development/python-modules/onepassword-sdk/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "onepassword" ];
> +
> +  meta = {
> +    description = "1Password Python SDK for programmatic secret management";
> +    homepage = "https://github.com/1Password/onepassword-sdk-python";
> +    changelog = "https://github.com/1Password/onepassword-sdk-python/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/1Password/onepassword-sdk-python/releases/tag/${finalAttrs.src.tag}";
```
