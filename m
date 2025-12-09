From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floresta: init at 0.9.0
Date: Tue, 09 Dec 2025 01:53:39 +0000
Message-ID: <468827.rc2600769785@nixpkgs.nixlore.dev>
In-Reply-To: <468827.patch.b8ab0e464722@nixpkgs.nixlore.dev>
References: <468827@nixpkgs.nixlore.dev> <468827.patch.b8ab0e464722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468827#discussion_r2600769785
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/floresta/package.nix b/pkgs/by-name/fl/floresta/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  # Tests rely on external services (bitcoind).
> +  doCheck = false;
> +
> +  strictDeps = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
See #208242
