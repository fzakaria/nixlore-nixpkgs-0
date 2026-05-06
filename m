From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpac: 2.4.0 -> 26.02.0
Date: Wed, 06 May 2026 23:07:49 +0000
Message-ID: <517291.rc3198050698@nixpkgs.nixlore.dev>
In-Reply-To: <517291.patch.6520f559dc7d@nixpkgs.nixlore.dev>
References: <517291@nixpkgs.nixlore.dev> <517291.patch.6520f559dc7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517291#discussion_r3198050698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
> @@ -39,28 +40,17 @@
> [...]
>  let
>    stable = rec {
> -    version = "2.4.0"; # See below TODO.
> +    version = "26.02.0";
>      src = fetchFromGitHub {
>        owner = "gpac";
>        repo = "gpac";
>        rev = "v${version}";

```suggestion
      tag = "v${version}";
```
