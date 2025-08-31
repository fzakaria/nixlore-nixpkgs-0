From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kolla: 19.4.0 -> 20.1.0
Date: Sun, 31 Aug 2025 18:48:47 +0000
Message-ID: <438869.rc2312585870@nixpkgs.nixlore.dev>
In-Reply-To: <438869.patch.32bcd797428a@nixpkgs.nixlore.dev>
References: <438869@nixpkgs.nixlore.dev> <438869.patch.32bcd797428a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438869#discussion_r2312585870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kolla/package.nix b/pkgs/by-name/ko/kolla/package.nix
> @@ -7,13 +7,13 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "openstack";
>      repo = "kolla";
> -    hash = "sha256-yVNMCqg6eAUhLg3iAjDkYpMoIKc6OksDri9jNpyaS7c=";
> +    hash = "sha256-vVP9EwxAY2NBSciPSOvVaoCu85QVdFduY5aXPUI03XI=";
>      rev = version;

```suggestion
    tag = version;
    hash = "sha256-vVP9EwxAY2NBSciPSOvVaoCu85QVdFduY5aXPUI03XI=";
```
