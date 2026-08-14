From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] culmus-fancy: init at 0.0.20240129.1
Date: Fri, 14 Aug 2026 18:43:39 +0000
Message-ID: <552619.rc3786343850@nixpkgs.nixlore.dev>
In-Reply-To: <552619.patch.eb2178d26027@nixpkgs.nixlore.dev>
References: <552619@nixpkgs.nixlore.dev> <552619.patch.eb2178d26027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552619#discussion_r3786343850
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260814184339.Q6Rfve3AZTKqMu8fkzVoo_N7k4cFqoTjOdhNkBHubQY@z>

> diff --git a/pkgs/by-name/cu/culmus-fancy/package.nix b/pkgs/by-name/cu/culmus-fancy/package.nix
> @@ -0,0 +1,48 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitLab,
> +  gitUpdater,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
`rec` is no longer preferred; use `finalAttrs` instead. See #315337.
