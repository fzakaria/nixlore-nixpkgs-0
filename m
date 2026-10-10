From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm-tt-plugin: init at 0.1.0-unstable-2026-10-09
Date: Sat, 10 Oct 2026 20:25:28 +0000
Message-ID: <569767.rc4239094445@nixpkgs.nixlore.dev>
In-Reply-To: <569767.patch.c67b2f70e2a5@nixpkgs.nixlore.dev>
References: <569767@nixpkgs.nixlore.dev> <569767.patch.c67b2f70e2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569767#discussion_r4239094445
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttnn/default.nix b/pkgs/development/python-modules/ttnn/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  '';
> +
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = tt-metal'.version;
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +    wheel

```suggestion
```
Not needed.
