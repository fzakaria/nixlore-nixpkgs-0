From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic: 0.10.3 -> 0.11.0
Date: Sun, 22 Feb 2026 04:52:32 +0000
Message-ID: <492665.rc2837124530@nixpkgs.nixlore.dev>
In-Reply-To: <492665.rc2836789714@nixpkgs.nixlore.dev>
References: <492665@nixpkgs.nixlore.dev> <492665.rc2836789714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492665#discussion_r2837124530
X-GitHub-Login: philipmw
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

Done, thanks!
