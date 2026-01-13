From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: fix Y2026 FileVersion overflow (backport dotnet/dotnet#4043)
Date: Tue, 13 Jan 2026 17:28:01 +0000
Message-ID: <479689.rc2687395449@nixpkgs.nixlore.dev>
In-Reply-To: <479689.patch.2ad880e960cc@nixpkgs.nixlore.dev>
References: <479689@nixpkgs.nixlore.dev> <479689.patch.2ad880e960cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479689#discussion_r2687395449
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/fix-y2026-updateassemblyinfo.patch b/pkgs/development/compilers/dotnet/fix-y2026-updateassemblyinfo.patch
> @@ -0,0 +1,41 @@
> +From: mulatta <67085791+mulatta@users.noreply.github.com>

Perhaps it would be better to fetch this from upstream?

https://raw.githubusercontent.com/dotnet/source-build-externals/3cd5b46c8de885676da380550396d5caf09f76c7/patches/azure-activedirectory-identitymodel-extensions-for-dotnet/0003-Fix-assembly-version-calculation-in-2026.patch

Something like this?
