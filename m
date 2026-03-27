From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chains: init at 1.6.3
Date: Fri, 27 Mar 2026 02:12:29 +0000
Message-ID: <503561.rc2998613611@nixpkgs.nixlore.dev>
In-Reply-To: <503561.patch.eae484f4e897@nixpkgs.nixlore.dev>
References: <503561@nixpkgs.nixlore.dev> <503561.patch.eae484f4e897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503561#discussion_r2998613611
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chains/package.nix b/pkgs/by-name/ch/chains/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  fetchurl,
> +  curl,
> +  cacert,
> +  oath-toolkit,
> +  _7zz,
> +  love,
> +  luajit,
> +  makeWrapper,

```suggestion
  makeBinaryWrapper,
```
