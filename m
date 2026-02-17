From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weathr: init at 1.4.0
Date: Tue, 17 Feb 2026 12:22:22 +0000
Message-ID: <489687.rc2816772249@nixpkgs.nixlore.dev>
In-Reply-To: <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
References: <489687@nixpkgs.nixlore.dev> <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489687#discussion_r2816772249
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weathr/package.nix b/pkgs/by-name/we/weathr/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoHash = "sha256-Yj1WxpOLL8GiVpCebPZQgdw+L9g+4CNY7n2z8PJQz4k=";
> +
> +  doCheck = false;
> +  meta = {
> +    description = "Terminal weather app with ascii animation";
> +    homepage = "https://github.com/veirt/weathr";
> +    license = with lib.licenses; [gpl3Plus];
> +    maintainers = with lib.maintainers; [sudo-mac phanirithvij];

Please format the code using

```
nix-shell --run treefmt
# or
nix-shell -p nixfmt --run "nixfmt pkgs/by-name/we/weathr/package.nix"
```
