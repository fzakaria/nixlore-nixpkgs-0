From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: 1.3.10 -> 1.3.12
Date: Sun, 15 Mar 2026 17:16:20 +0000
Message-ID: <500114.rc2937033212@nixpkgs.nixlore.dev>
In-Reply-To: <500114.rc2937003598@nixpkgs.nixlore.dev>
References: <500114@nixpkgs.nixlore.dev> <500114.rc2937003598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500114#discussion_r2937033212
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/assetripper/package.nix b/pkgs/by-name/as/assetripper/package.nix
> @@ -67,6 +78,8 @@ buildDotnetModule (finalAttrs: {
>    dotnet-sdk = dotnetCorePackages.sdk_10_0;
>    dotnet-runtime = finalAttrs.dotnet-sdk.aspnetcore;
>  
> +  passthru.updateScript = nix-update-script { };

I think im mistaken after all, i can find this being predefined for Python packages for example, but DotNet seems to not have that as a default. Odd, but works for me.
