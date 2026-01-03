From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filterpath: 1.0.3 -> 1.0.4
Date: Sat, 03 Jan 2026 02:33:45 +0000
Message-ID: <476477.rc2658662862@nixpkgs.nixlore.dev>
In-Reply-To: <476477.patch.cacaf6d7b154@nixpkgs.nixlore.dev>
References: <476477@nixpkgs.nixlore.dev> <476477.patch.cacaf6d7b154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476477#discussion_r2658662862
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filterpath/package.nix b/pkgs/by-name/fi/filterpath/package.nix
> @@ -20,20 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    runHook postCheck
> -  '';
>  
>    meta = {
>      homepage = "https://github.com/Sigmanificient/filterpath";
>      description = "Retrieve a valid path from a messy piped line";
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ sigmanificient ];

```suggestion
    maintainers = with lib.maintainers; [ 
    	sigmanificient
    	eveeifyeve # Darwin
    ];
```
