From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic: 0.10.3 -> 0.11.0
Date: Sat, 21 Feb 2026 23:05:46 +0000
Message-ID: <492665.rc2836789714@nixpkgs.nixlore.dev>
In-Reply-To: <492665.patch.5a747bdfd9f4@nixpkgs.nixlore.dev>
References: <492665@nixpkgs.nixlore.dev> <492665.patch.5a747bdfd9f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492665#discussion_r2836789714
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustic/package.nix b/pkgs/by-name/ru/rustic/package.nix
> @@ -5,22 +5,26 @@
> [...]
>  
> -  cargoHash = "sha256-RIkOyx1paYKeytNPAcD402hBQi36gys+6lMnmoR24L8=";
> +  cargoHash = "sha256-4yiWIlibYldr3qny0KRRIHBqHCx6R9gDiiheGkJrwEY=";
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [
> +    installShellFiles
> +    tzdata

`nativeCheckInputs`?
