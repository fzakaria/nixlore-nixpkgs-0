From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 2.6.2 -> 3.0.0
Date: Fri, 25 Jul 2025 04:49:36 +0000
Message-ID: <428228.rc2230130386@nixpkgs.nixlore.dev>
In-Reply-To: <428228.patch.3b76b7dd0b3a@nixpkgs.nixlore.dev>
References: <428228@nixpkgs.nixlore.dev> <428228.patch.3b76b7dd0b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428228#discussion_r2230130386
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
> @@ -24,17 +24,13 @@
> [...]
>    pname = "kea";
> -  version = "2.6.2"; # only even minor versions are stable
> +  version = "3.0.0"; # only even minor versions are stable
>  
>    src = fetchurl {
> -    url = "https://ftp.isc.org/isc/${pname}/${version}/${pname}-${version}.tar.gz";
> -    hash = "sha256-ilC2MQNzS1nDuGGczWdm0t/uPwLjpfnzq8HNVfcPpCQ=";
> +    url = "https://ftp.isc.org/isc/${pname}/${version}/${pname}-${version}.tar.xz";

https://github.com/NixOS/nixpkgs/issues/310373

```suggestion
    url = "https://ftp.isc.org/isc/kea/${version}/kea-${version}.tar.xz";
```
