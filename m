From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ov: 0.51.1 -> 0.54.0, adopt
Date: Mon, 13 Jul 2026 09:57:30 +0000
Message-ID: <540981.rc3569678638@nixpkgs.nixlore.dev>
In-Reply-To: <540981.patch.2fef3bc53877@nixpkgs.nixlore.dev>
References: <540981@nixpkgs.nixlore.dev> <540981.patch.2fef3bc53877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540981#discussion_r3569678638
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ov/package.nix b/pkgs/by-name/ov/ov/package.nix
> @@ -61,10 +64,18 @@ buildGoModule (finalAttrs: {
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests = {
> +      version = testers.testVersion {
> +        package = ov;
> +        version = "v${finalAttrs.version}";
> +      };
>      };

```suggestion
};
```
This one can go now.
