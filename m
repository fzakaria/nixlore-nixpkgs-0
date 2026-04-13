From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: Add missing datasets dependency for local "transformers" text-to-speech (TTS)
Date: Mon, 13 Apr 2026 20:07:39 +0000
Message-ID: <509699.rc3075520602@nixpkgs.nixlore.dev>
In-Reply-To: <509699.patch.b1775fcbbb84@nixpkgs.nixlore.dev>
References: <509699@nixpkgs.nixlore.dev> <509699.patch.b1775fcbbb84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509699#discussion_r3075520602
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasets/3.nix b/pkgs/development/python-modules/datasets/3.nix
> @@ -0,0 +1,85 @@
> [...]
> +  pandas,
> +  pyarrow,
> +  pyyaml,
> +  requests,
> +  tqdm,
> +  xxhash,
> +}:
> +buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
