From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: fix Y2026 FileVersion overflow (backport dotnet/dotnet#4043)
Date: Tue, 13 Jan 2026 17:30:31 +0000
Message-ID: <479689.rc2687403333@nixpkgs.nixlore.dev>
In-Reply-To: <479689.patch.2ad880e960cc@nixpkgs.nixlore.dev>
References: <479689@nixpkgs.nixlore.dev> <479689.patch.2ad880e960cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479689#discussion_r2687403333
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/fix-y2026-common-props.patch b/pkgs/development/compilers/dotnet/fix-y2026-common-props.patch
> @@ -0,0 +1,40 @@
> +From: mulatta <67085791+mulatta@users.noreply.github.com>

And for this patch perhaps

https://raw.githubusercontent.com/dotnet/source-build-reference-packages/bb5795321ecc985568e8ebb4242530725d53a3dd/src/externalPackages/patches/azure-activedirectory-identitymodel-extensions-for-dotnet/0002-Fix-assembly-version-calculation-in-2026.patch

?
