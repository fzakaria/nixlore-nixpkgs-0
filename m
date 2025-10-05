From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chow-kick: remove unneeded dependencies
Date: Sun, 05 Oct 2025 12:49:14 +0000
Message-ID: <448761.rc2404469433@nixpkgs.nixlore.dev>
In-Reply-To: <448761.patch.18ca25e57785@nixpkgs.nixlore.dev>
References: <448761@nixpkgs.nixlore.dev> <448761.patch.18ca25e57785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448761#discussion_r2404469433
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chow-kick/package.nix b/pkgs/by-name/ch/chow-kick/package.nix
> @@ -95,12 +61,12 @@ stdenv.mkDerivation (finalAttrs: {
>      cp ChowKick_artefacts/Release/Standalone/ChowKick  $out/bin
>    '';
>  
> -  meta = with lib; {
> +  meta =  {

CI caught this small double space!
```suggestion
  meta = {
```
