From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: 1.5.1 -> 1.6.0
Date: Mon, 16 Feb 2026 15:16:14 +0000
Message-ID: <490916.rc2812917464@nixpkgs.nixlore.dev>
In-Reply-To: <490916.patch.af4533798a58@nixpkgs.nixlore.dev>
References: <490916@nixpkgs.nixlore.dev> <490916.patch.af4533798a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490916#discussion_r2812917464
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
> @@ -39,6 +39,10 @@ stdenvNoCC.mkDerivation {
>      runHook postUnpack
>    '';
>  
> +  postPatch = ''
> +    ls -al extism-js
> +  '';

Is this leftover from debugging?
