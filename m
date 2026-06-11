From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.11.1 -> 0.11.4
Date: Thu, 11 Jun 2026 06:38:06 +0000
Message-ID: <529982.rc3393804444@nixpkgs.nixlore.dev>
In-Reply-To: <529982.rc3393607098@nixpkgs.nixlore.dev>
References: <529982@nixpkgs.nixlore.dev> <529982.rc3393607098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529982#discussion_r3393804444
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -44,13 +44,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    pnpmRoot = "../..";
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
> -    pnpm = pnpm_10;
> +    pnpm = pnpm_11;
>      fetcherVersion = 3;
> -    hash = "sha256-AnCxGeYaA5pY3tXA8e03fAXvU/mj4mBP0ZA3MUkodNo=";
> +    hash = "sha256-K6KQfXKBopTFJ4LKbFYSe0wVtwWkkhj40nMzYosBeGw=";

the github build seems to run concurrent builds, the derivation that completed its fixup phase does succeed, but the top derivation fails to start because of the erroneous hash above
