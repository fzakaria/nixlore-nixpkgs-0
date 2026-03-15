From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: 1.3.10 -> 1.3.12
Date: Sun, 15 Mar 2026 16:50:50 +0000
Message-ID: <500114.rc2937003598@nixpkgs.nixlore.dev>
In-Reply-To: <500114.patch.46b409f34cb4@nixpkgs.nixlore.dev>
References: <500114@nixpkgs.nixlore.dev> <500114.patch.46b409f34cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500114#discussion_r2937003598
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

I believe is isnt needed and the same as default. I could be wrong, but please double check
