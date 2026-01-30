From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadcn: 2.0.3 -> 3.7.0
Date: Fri, 30 Jan 2026 22:49:04 +0000
Message-ID: <485385.rc2748283831@nixpkgs.nixlore.dev>
In-Reply-To: <485385.patch.0db4ceb12cf5@nixpkgs.nixlore.dev>
References: <485385@nixpkgs.nixlore.dev> <485385.patch.0db4ceb12cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485385#discussion_r2748283831
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadcn/package.nix b/pkgs/by-name/sh/shadcn/package.nix
> @@ -31,7 +31,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        ;
>      pnpm = pnpm_9;
>      fetcherVersion = 1;

Try to set the version to `2` here. I think it may prevent the hash from depending on the build platform.
