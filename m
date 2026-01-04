From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subunit: 1.4.2 -> 1.4.5
Date: Sun, 04 Jan 2026 16:12:30 +0000
Message-ID: <465420.rc2659767852@nixpkgs.nixlore.dev>
In-Reply-To: <465420.patch.a819a30eb289@nixpkgs.nixlore.dev>
References: <465420@nixpkgs.nixlore.dev> <465420.patch.a819a30eb289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465420#discussion_r2659767852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subunit/package.nix b/pkgs/by-name/su/subunit/package.nix
> @@ -38,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    strictDeps = true;
>  
> -  postFixup = "wrapPythonPrograms";
> +  passthru.updateScript = nix-update-script;
>  
>    meta = {
>      description = "Streaming protocol for test results";

please update the homepage, too
