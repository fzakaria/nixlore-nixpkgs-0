From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xray-tun: init at 0.0.8
Date: Mon, 29 Dec 2025 22:56:04 +0000
Message-ID: <475169.rc2651905878@nixpkgs.nixlore.dev>
In-Reply-To: <475169.patch.cf8e87305382@nixpkgs.nixlore.dev>
References: <475169@nixpkgs.nixlore.dev> <475169.patch.cf8e87305382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475169#discussion_r2651905878
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xray-tun/package.nix b/pkgs/by-name/xr/xray-tun/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildGoModule {
> +  pname = "xray-tun";
> +  version = "0.0.8-unstable-2025-12-29";

Could you open an issue upstream asking for a tagged release and reference it here?


```suggestion
  version = "0.0.8-unstable-2025-12-29"; # url to issue
```
