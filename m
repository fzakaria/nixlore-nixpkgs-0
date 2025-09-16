From: "florian-sanders-cc" <florian-sanders-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clever-tools: 3.14.1 -> 4.1.0
Date: Tue, 16 Sep 2025 09:40:31 +0000
Message-ID: <443126.rc2351706448@nixpkgs.nixlore.dev>
In-Reply-To: <443126.rc2350304658@nixpkgs.nixlore.dev>
References: <443126@nixpkgs.nixlore.dev> <443126.rc2350304658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443126#discussion_r2351706448
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
> @@ -11,27 +11,31 @@
> [...]
> +  npmDepsHash = "sha256-skJLeqAO75U2owaP4CDJANCmxMX0NYk1o+e/WDeGCDA=";
>  
>    nativeBuildInputs = [
>      installShellFiles
>      makeWrapper
>    ];
>  
> +  buildPhase = ''

Always forget about this :sweat_smile:, should be fixed, thanks!
