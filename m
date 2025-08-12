From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empire-compiler: init at 0.3.3
Date: Tue, 12 Aug 2025 01:08:57 +0000
Message-ID: <432397.rc2268337174@nixpkgs.nixlore.dev>
In-Reply-To: <432397.patch.5978a51e11d1@nixpkgs.nixlore.dev>
References: <432397@nixpkgs.nixlore.dev> <432397.patch.5978a51e11d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432397#discussion_r2268337174
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empire-compiler/package.nix b/pkgs/by-name/em/empire-compiler/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_9_0;
> +  dotnet-runtime = dotnetCorePackages.aspnetcore_9_0;
> +  nugetDeps = ./deps.json;
> +
> +  projectFile = "EmpireCompiler/EmpireCompiler.csproj";
> +
> +  passthru = {

```suggestion
  passthru = {
    updateScript = nix-update-script { };
```
