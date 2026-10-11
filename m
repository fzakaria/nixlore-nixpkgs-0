From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototext: init at 0.3.0
Date: Sun, 11 Oct 2026 13:37:15 +0000
Message-ID: <572580.rc4241770701@nixpkgs.nixlore.dev>
In-Reply-To: <572580.patch.259af5471039@nixpkgs.nixlore.dev>
References: <572580@nixpkgs.nixlore.dev> <572580.patch.259af5471039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572580#discussion_r4241770701
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototext/package.nix b/pkgs/by-name/pr/prototext/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  protobuf,
> +  versionCheckHook,
> +  nix-update-script,
> +  stdenv,

```suggestion
  lib,
  stdenv,
  rustPlatform,
  fetchFromGitHub,
  installShellFiles,
  protobuf,
  versionCheckHook,
  
  # passthru
  nix-update-script,
```
