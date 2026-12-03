From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rage: 0.12.1 -> 0.13.0
Date: Thu, 03 Dec 2026 14:01:32 +0000
Message-ID: <596232.rc4785812591@nixpkgs.nixlore.dev>
In-Reply-To: <596232.patch.d307c6b02f65@nixpkgs.nixlore.dev>
References: <596232@nixpkgs.nixlore.dev> <596232.patch.d307c6b02f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596232#discussion_r4785812591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rage/package.nix b/pkgs/by-name/ra/rage/package.nix
> @@ -1,48 +1,56 @@
> [...]
>    '';
>  
>    meta = {
>      description = "Simple, secure and modern encryption tool with small explicit keys, no config options, and UNIX-style composability";
>      homepage = "https://github.com/str4d/rage";
> -    changelog = "https://github.com/str4d/rage/blob/v${finalAttrs.version}/rage/CHANGELOG.md";
> +    changelog = "https://github.com/str4d/rage/blob/${finalAttrs.src.tag}/rage/CHANGELOG.md";
>      license = with lib.licenses; [

We could use the new OR syntax here
