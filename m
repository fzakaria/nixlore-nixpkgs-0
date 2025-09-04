From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.3.5 -> 2.4.1, fix SVG display
Date: Thu, 04 Sep 2025 22:12:03 +0000
Message-ID: <439296.rc2323654099@nixpkgs.nixlore.dev>
In-Reply-To: <439296.rc2320268631@nixpkgs.nixlore.dev>
References: <439296@nixpkgs.nixlore.dev> <439296.rc2320268631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439296#discussion_r2323654099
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

Then try using the hack in `pkgs/by-name/py/pyspread/package.nix`? It's never a good idea to manually construct the wrapper arguments..
