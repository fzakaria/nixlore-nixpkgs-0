From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: 0.42.0 -> 0.44.0
Date: Tue, 17 Nov 2026 21:25:12 +0000
Message-ID: <589524.rc4605989015@nixpkgs.nixlore.dev>
In-Reply-To: <589524.rc4604173985@nixpkgs.nixlore.dev>
References: <589524@nixpkgs.nixlore.dev> <589524.rc4604173985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589524#discussion_r4605989015
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
> @@ -303,31 +331,35 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>      ]
>      ++ bundledTools;
>  
> -  versionCheckProgram = "${placeholder "out"}/bin/headroom";
> -
> -  preCheck = ''
> +  preCheck =
>      # Fail fast for optional Hugging Face models, which cannot be downloaded in the test sandbox.

Yes, for this very reason I prefer outside.
