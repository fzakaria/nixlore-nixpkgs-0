From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: update pnpm.fetchDeps hash
Date: Fri, 18 Jul 2025 14:53:21 +0000
Message-ID: <426407.rc2216268864@nixpkgs.nixlore.dev>
In-Reply-To: <426407.patch.58008352e703@nixpkgs.nixlore.dev>
References: <426407@nixpkgs.nixlore.dev> <426407.patch.58008352e703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426407#discussion_r2216268864
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
> @@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
>    pnpmDeps = pnpm_10.fetchDeps {
>      inherit (finalAttrs) pname version src;
>      fetcherVersion = 1;

Maybe bump the fetcherVersion to `2` to make the hash more stable
