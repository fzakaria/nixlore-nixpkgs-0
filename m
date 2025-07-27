From: "alexandrutocar" <alexandrutocar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonicradio: init at 0.7.4
Date: Sun, 27 Jul 2025 15:46:24 +0000
Message-ID: <428849.rc2234037017@nixpkgs.nixlore.dev>
In-Reply-To: <428849.rc2234034146@nixpkgs.nixlore.dev>
References: <428849@nixpkgs.nixlore.dev> <428849.rc2234034146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428849#discussion_r2234037017
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonicradio/package.nix b/pkgs/by-name/so/sonicradio/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    repo = "sonicradio";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-O1t96KvWW5n8fjtpxSD6OvEgq5i7/AzVaoY5ZEmGGLs=";
> +  };
> +
> +  vendorHash = "sha256-qjaOUXS8bolwlEJXk8xr8wVf7hru1apjTsr2U6tFb0U=";
> +
> +  nativeBuildInputs = [

unfortunately `sonicradio` does not have `-version` flag.

```sh
> Usage of sonicradio:
>   -debug
>          use -debug arg to log to a file
```
