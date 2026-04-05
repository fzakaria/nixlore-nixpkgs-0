From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnparser: init at 1.14.2
Date: Sun, 05 Apr 2026 05:43:55 +0000
Message-ID: <506869.rc3036448042@nixpkgs.nixlore.dev>
In-Reply-To: <506869.patch.5e9b494b809c@nixpkgs.nixlore.dev>
References: <506869@nixpkgs.nixlore.dev> <506869.patch.5e9b494b809c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506869#discussion_r3036448042
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnparser/package.nix b/pkgs/by-name/gn/gnparser/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  vendorHash = "sha256-Oitse5Te35Cs8Ub7ueDw60JM5p8FOsyMsZif8OQQ+uE=";
> +
> +  subPackages = [ "gnparser" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/gnames/gnparser/ent/version.Version=${version}"

```suggestion
    "-X github.com/gnames/gnparser/ent/version.Version=${finalAttrs.version}"
```
