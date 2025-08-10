From: "vinnybod" <vinnybod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empire-compiler: init at 0.3.3
Date: Sun, 10 Aug 2025 18:36:50 +0000
Message-ID: <432397.rc2265394297@nixpkgs.nixlore.dev>
In-Reply-To: <432397.rc2265121129@nixpkgs.nixlore.dev>
References: <432397@nixpkgs.nixlore.dev> <432397.rc2265121129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432397#discussion_r2265394297
X-GitHub-Login: vinnybod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empire-compiler/package.nix b/pkgs/by-name/em/empire-compiler/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dotnet-runtime = dotnetCorePackages.aspnetcore_9_0;
> +  nugetDeps = ./deps.json;
> +
> +  projectFile = "EmpireCompiler/EmpireCompiler.csproj";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/BC-SECURITY/Empire-Compiler";
> +    description = "The Empire Compiler started as the compiler of the Covenant project. It has since evolved to be an integral part of the Empire framework, aiding in the dynamic compilation and obfuscation of payloads.";

```C# Compiler for Empire```

@fzakaria
