From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnschef: migrate to by-name and update Python packaging
Date: Wed, 14 Jan 2026 21:30:19 +0000
Message-ID: <480168.rc2692118258@nixpkgs.nixlore.dev>
In-Reply-To: <480168.patch.a9651b190bfb@nixpkgs.nixlore.dev>
References: <480168@nixpkgs.nixlore.dev> <480168.patch.a9651b190bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480168#discussion_r2692118258
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnschef/package.nix b/pkgs/by-name/dn/dnschef/package.nix
> @@ -1,27 +1,26 @@
>  {
> -  buildPythonApplication,
> +  python3Packages,
>    fetchFromGitHub,
> -  dnslib,
>    lib,

The `lib` parameter is imported but appears to be unused in this package definition. The `meta` section doesn't use any `lib` utilities. Consider removing this unused import to keep the function signature clean.
