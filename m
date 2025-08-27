From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbom-tool: init at 4.1.0
Date: Wed, 27 Aug 2025 17:07:31 +0000
Message-ID: <434631.rc2304719914@nixpkgs.nixlore.dev>
In-Reply-To: <434631.patch.3917b65ffe24@nixpkgs.nixlore.dev>
References: <434631@nixpkgs.nixlore.dev> <434631.patch.3917b65ffe24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434631#discussion_r2304719914
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbom-tool/package.nix b/pkgs/by-name/sb/sbom-tool/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    hash = "sha256-U233dQZrIjnriyQiLK/7k14OUvddqX0D6lLox3CO6qg=";
> +  };
> +
> +  projectFile = "src/Microsoft.Sbom.Tool/Microsoft.Sbom.Tool.csproj";
> +  nugetDeps = ./deps.json;
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;

Setting the runtime is likely redundant.
