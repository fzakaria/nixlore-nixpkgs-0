From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.3.5 -> 2.4.1, fix SVG display
Date: Wed, 03 Sep 2025 21:32:13 +0000
Message-ID: <439296.rc2320268631@nixpkgs.nixlore.dev>
In-Reply-To: <439296.patch.4a135469532e@nixpkgs.nixlore.dev>
References: <439296@nixpkgs.nixlore.dev> <439296.patch.4a135469532e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439296#discussion_r2320268631
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -1,42 +1,34 @@
> [...]
> -    hash = "sha256-zhTDr4GyE4jridK3ee8ae3v5behMbuo86q9WdrBVqQg=";
> +    hash = "sha256-nzhhtnKKOHA+Cw1y+BpYsyQklzkDnmFRKGIfaJ/dmaQ=";
>    };
>  
> -  nativeBuildInputs = with python3.pkgs; [
> +  build-system = [
>      poetry-core
> -    wrapQtAppsHook

`wrapQtAppsHook` should work for any application, it only operates on the resulting executable.
