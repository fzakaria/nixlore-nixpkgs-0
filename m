From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 16:36:28 +0000
Message-ID: <553241.rc3806056801@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.1f815265573d@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.1f815265573d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3806056801
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_protocol_conv/default.nix b/pkgs/development/ocaml-modules/ppx_protocol_conv/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  alcotest,
> +}:
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "ppx_protocol_conv";
> +  version = "5.2.3";
> +
> +  minimalOCamlVersion = "4.08";

```suggestion
```
