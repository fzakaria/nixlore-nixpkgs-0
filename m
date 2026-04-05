From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termframe: init at 0.8.5
Date: Sun, 05 Apr 2026 18:32:13 +0000
Message-ID: <506863.rc3037198577@nixpkgs.nixlore.dev>
In-Reply-To: <506863.patch.c51e86be7594@nixpkgs.nixlore.dev>
References: <506863@nixpkgs.nixlore.dev> <506863.patch.c51e86be7594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506863#discussion_r3037198577
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termframe/package.nix b/pkgs/by-name/te/termframe/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''
> +    set -eo pipefail
> +

```suggestion
```
already default-ish behaviour
