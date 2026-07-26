From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eiskaltdcpp: 2.4.2 -> 2.4.2-unstable-2024-11-25
Date: Sun, 26 Jul 2026 12:25:37 +0000
Message-ID: <533981.rc3652471672@nixpkgs.nixlore.dev>
In-Reply-To: <533981.patch.d7dc3587088e@nixpkgs.nixlore.dev>
References: <533981@nixpkgs.nixlore.dev> <533981.patch.d7dc3587088e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533981#discussion_r3652471672
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiskaltdcpp/package.nix b/pkgs/by-name/ei/eiskaltdcpp/package.nix
> @@ -18,24 +18,17 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "eiskaltdcpp";
>      repo = "eiskaltdcpp";
> -    rev = "v${version}";
> -    sha256 = "sha256-JmAopXFS6MkxW0wDQ1bC/ibRmWgOpzU0971hcqAehLU=";
> +    rev = "697db4b03e3d9ffa48b3d4c74fd043dee7663266";
> +    sha256 = "sha256-6ExzvfBzV/iVMjdObW76usexm9MW5xwyvTisAFPLQ6Y=";

Nit:
```suggestion
    hash = "sha256-6ExzvfBzV/iVMjdObW76usexm9MW5xwyvTisAFPLQ6Y=";
```
