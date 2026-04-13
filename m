From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfr: build from source
Date: Mon, 13 Apr 2026 09:40:14 +0000
Message-ID: <509333.rc3072105895@nixpkgs.nixlore.dev>
In-Reply-To: <509333.rc3070372523@nixpkgs.nixlore.dev>
References: <509333@nixpkgs.nixlore.dev> <509333.rc3070372523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509333#discussion_r3072105895
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfr/package.nix b/pkgs/by-name/cf/cfr/package.nix
> @@ -1,39 +1,50 @@
> [...]
> +      --add-flags "-jar $out/share/cfr/cfr-${version}.jar"
> +
> +    runHook postInstall
>    '';
>  
>    meta = {
>      description = "Another java decompiler";
> -    mainProgram = "cfr";

mainProgram was not removed, I re-added the longDescription
