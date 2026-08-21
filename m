From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Fri, 21 Aug 2026 09:40:45 +0000
Message-ID: <553241.rc3829170302@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.f0d23b4df3b6@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.f0d23b4df3b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3829170302
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix b/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix
> @@ -0,0 +1,196 @@
> [...]
> +  alcotest,
> +  autofonce,
> +  goblint-cil,
> +  gcc,
> +  bison,
> +  buildPackages,
> +  versionCheckHook,
> +  gnucobol' ? gnucobol.overrideAttrs (old: {

```
Executing versionCheckPhase
versionCheckHook: Package `gnucobol` does not have the `meta.mainProgram` attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising e>
versionCheckHook: /nix/store/8g6gm6crdg48jiv38f881fdhhmpc3r1v-gnucobol-3.2-unstable-2025-12-04-bin/bin/gnucobol was not found, or is not an executable
```
