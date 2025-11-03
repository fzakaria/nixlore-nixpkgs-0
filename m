From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Mon, 03 Nov 2025 19:55:59 +0000
Message-ID: <447549.rc2487683279@nixpkgs.nixlore.dev>
In-Reply-To: <447549.patch.483f6dc0d811@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev> <447549.patch.483f6dc0d811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2487683279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfctl/package.nix b/pkgs/by-name/tf/tfctl/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  kubectl,
> +}:
> +buildGoModule (finalAttrs: {
> +  name = "tfctl";

```suggestion
  pname = "tfctl";
```
