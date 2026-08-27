From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: split out modular services options to a separate section
Date: Thu, 27 Aug 2026 04:09:06 +0000
Message-ID: <519015.rc3868644381@nixpkgs.nixlore.dev>
In-Reply-To: <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
References: <519015@nixpkgs.nixlore.dev> <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519015#discussion_r3868644381
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/modules/modular-services.section.md b/doc/modules/modular-services.section.md
> @@ -0,0 +1,108 @@
> [...]
> +In NixOS, services were traditionally defined using sets of options *in* modules, not *as* modules. This made them non-modular, resulting in problems with composability, reuse, and portability.
> +
> +A configuration management framework is an application of `evalModules` with the `class` and `specialArgs` input attribute set to particular values.
> +NixOS is such a configuration management framework, and so are [Home Manager](https://github.com/nix-community/home-manager),
> +[`nimi`](https://github.com/weyl-ai/nimi) and [`finix`](https://github.com/finix-community/finix).
> +
> +The service management component of a configuration management framework is the set of module options that connects Nix expressions with the underlying service (or process) manager.
> +For NixOS this is the module wrapping [`systemd`](https://systemd.io/), on `finix` this is the module wrapping [`finit`](https://github.com/finit-project/finit).

```suggestion
For NixOS this is the module wrapping [`systemd`](https://systemd.io/), on `finix` this is the module wrapping [`finit`](https://github.com/finit-project/finit) and so on for additional service (or process) managers.
```
