From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: dotnet sdk 6 -> 9
Date: Sat, 13 Dec 2025 23:10:55 +0000
Message-ID: <470522.rc2616585381@nixpkgs.nixlore.dev>
In-Reply-To: <470522.patch.8e7fcdaa47cc@nixpkgs.nixlore.dev>
References: <470522@nixpkgs.nixlore.dev> <470522.patch.8e7fcdaa47cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470522#discussion_r2616585381
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -79,18 +72,52 @@ buildDotnetModule rec {
> [...]
> +      -#endif
> +       [assembly: AssemblyCompany("Antmicro")]
> +       [assembly: AssemblyProduct("Renode")]
> +       [assembly: AssemblyCopyright("(c) Antmicro")]
> +       [assembly: AssemblyCulture("")]
> +       [assembly: AssemblyMetadata("BinaryName", "renode")]
> +
> +      -#if (PLATFORM_WINDOWS && NET5_0_OR_GREATER)

Ditto
