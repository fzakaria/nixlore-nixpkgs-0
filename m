From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searchix: init at 0.4.4
Date: Thu, 05 Mar 2026 17:11:21 +0000
Message-ID: <496233.rc2891252735@nixpkgs.nixlore.dev>
In-Reply-To: <496233.patch.f7f476c9c28c@nixpkgs.nixlore.dev>
References: <496233@nixpkgs.nixlore.dev> <496233.patch.f7f476c9c28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496233#discussion_r2891252735
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/searchix/package.nix b/pkgs/by-name/se/searchix/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  tags = [ "embed" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X"
> +    "alin.ovh/searchix/internal/config.Version=${version}"

```suggestion
    "-X=alin.ovh/searchix/internal/config.Version=${finalAttrs.version}"
```
For readability
