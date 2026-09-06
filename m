From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-tui: 1.11.3 -> 2.0.0
Date: Sun, 06 Sep 2026 19:11:03 +0000
Message-ID: <560649.rc3944974976@nixpkgs.nixlore.dev>
In-Reply-To: <560649.patch.101ed991b357@nixpkgs.nixlore.dev>
References: <560649@nixpkgs.nixlore.dev> <560649.patch.101ed991b357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560649#discussion_r3944974976
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-tui/package.nix b/pkgs/by-name/po/podman-tui/package.nix
> @@ -9,13 +9,13 @@
>  
>  buildGoModule (finalAttrs: {
>    pname = "podman-tui";
> -  version = "1.11.3";
> +  version = "2.0.0";

```suggestion
  version = "2.0.0";
  __structuredAttrs = true;
```
