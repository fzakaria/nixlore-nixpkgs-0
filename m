From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logana: Init at 1.0.1
Date: Sun, 16 Nov 2025 16:00:14 +0000
Message-ID: <462283.rc2532048630@nixpkgs.nixlore.dev>
In-Reply-To: <462283.patch.86aa9b4e0432@nixpkgs.nixlore.dev>
References: <462283@nixpkgs.nixlore.dev> <462283.patch.86aa9b4e0432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462283#discussion_r2532048630
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logana/package.nix b/pkgs/by-name/lo/logana/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "logana";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "emilycares";
> +    repo = pname;

```suggestion
    repo = "logana";
```
https://github.com/NixOS/nixpkgs/issues/277994
