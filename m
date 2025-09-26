From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Enable checkPhase
Date: Fri, 26 Sep 2025 13:19:35 +0000
Message-ID: <446336.rc2382413360@nixpkgs.nixlore.dev>
In-Reply-To: <446336.patch.70007a22280c@nixpkgs.nixlore.dev>
References: <446336@nixpkgs.nixlore.dev> <446336.patch.70007a22280c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446336#discussion_r2382413360
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -48,6 +46,11 @@ buildGo125Module {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  # Tests use /homeless-shelter

I think using `writableTmpDirAsHomeHook` is the newer pattern.
