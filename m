From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interstellar: 0.11.1 -> 0.11.2
Date: Sat, 18 Apr 2026 22:16:30 +0000
Message-ID: <508181.rc3105921675@nixpkgs.nixlore.dev>
In-Reply-To: <508181.rc3086370158@nixpkgs.nixlore.dev>
References: <508181@nixpkgs.nixlore.dev> <508181.rc3086370158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508181#discussion_r3105921675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -54,14 +70,14 @@ flutter338.buildFlutterApplication {
>    '';
>  
>    extraWrapProgramArgs = ''
> -    --prefix LD_LIBRARY_PATH : $out/app/${pname}/lib
> +    --prefix LD_LIBRARY_PATH : $out/app/${finalAttrs.pname}/lib

Substituting pname like this is an antipattern not to be done and if upstream does it or not does not change that we try to phase out and remove those patterns in nixpkgs.
