From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ov: 0.51.1 -> 0.54.0, adopt
Date: Sun, 12 Jul 2026 20:01:02 +0000
Message-ID: <540981.rc3567017792@nixpkgs.nixlore.dev>
In-Reply-To: <540981.patch.2fef3bc53877@nixpkgs.nixlore.dev>
References: <540981@nixpkgs.nixlore.dev> <540981.patch.2fef3bc53877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540981#discussion_r3567017792
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ov/package.nix b/pkgs/by-name/ov/ov/package.nix
> @@ -12,16 +12,16 @@
>  
>  buildGoModule (finalAttrs: {
>    pname = "ov";
> -  version = "0.51.1";
> +  version = "0.54.0";

```suggestion
  version = "0.54.0";
  
  __structuredAttrs = true;
```
