From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source2viewer-cli: init at 19.1
Date: Mon, 20 Apr 2026 11:29:31 +0000
Message-ID: <511613.rc3110278108@nixpkgs.nixlore.dev>
In-Reply-To: <511613.patch.f01f0cf936ed@nixpkgs.nixlore.dev>
References: <511613@nixpkgs.nixlore.dev> <511613.patch.f01f0cf936ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511613#discussion_r3110278108
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/source2viewer-cli/package.nix b/pkgs/by-name/so/source2viewer-cli/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  dotnet-runtime = dotnetCorePackages.runtime_10_0;
> +  nugetDeps = ./deps.json;
> +
> +  executables = [ "Source2Viewer-CLI" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

add `meta.changelog`

https://github.com/ValveResourceFormat/ValveResourceFormat/releases/tag/19.1
