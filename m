From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaiiu-immich-proxy: init at 0.1.0 and module
Date: Wed, 04 Feb 2026 00:28:12 +0000
Message-ID: <485983.rc2761624885@nixpkgs.nixlore.dev>
In-Reply-To: <485983.patch.1d55f361fc21@nixpkgs.nixlore.dev>
References: <485983@nixpkgs.nixlore.dev> <485983.patch.1d55f361fc21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485983#discussion_r2761624885
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaiiu-immich-proxy/package.nix b/pkgs/by-name/ya/yaiiu-immich-proxy/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "yaiiu-immich-proxy";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "FawenYo";
> +    repo = "YAIIU";
> +    rev = "v${version}";
> +    sha256 = "sha256-uVOSszp2oKtzFCGb9nWdLPqucWavM9dcg6Ba7HR8NfQ=";

```suggestion
    hash = "sha256-uVOSszp2oKtzFCGb9nWdLPqucWavM9dcg6Ba7HR8NfQ=";
```
