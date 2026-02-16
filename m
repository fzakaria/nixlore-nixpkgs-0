From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tcia-utils: init at 3.2.1
Date: Mon, 16 Feb 2026 19:08:33 +0000
Message-ID: <491065.rc2813742865@nixpkgs.nixlore.dev>
In-Reply-To: <491065.patch.9727939258f4@nixpkgs.nixlore.dev>
References: <491065@nixpkgs.nixlore.dev> <491065.patch.9727939258f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491065#discussion_r2813742865
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tcia-utils/default.nix b/pkgs/development/python-modules/tcia-utils/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  pythonRemoveDeps = [ "bs4" ];
> +
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "tcia_utils" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
https://github.com/NixOS/nixpkgs/issues/371862
