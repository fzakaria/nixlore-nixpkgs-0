From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetragon: 1.7.1 -> 1.8.0, versionCheckHook
Date: Sun, 08 Nov 2026 00:28:52 +0000
Message-ID: <583466.rc4504320310@nixpkgs.nixlore.dev>
In-Reply-To: <583466.patch.769e9353d589@nixpkgs.nixlore.dev>
References: <583466@nixpkgs.nixlore.dev> <583466.patch.769e9353d589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583466#discussion_r4504320310
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
> @@ -3,28 +3,30 @@
> [...]
>    installShellFiles,
>    nix-update-script,
> +  versionCheckHook,
>  }:
>  let
> -  # https://github.com/cilium/tetragon/issues/5389
> -  clang = clang_20;
> +  go = go_latest;

using `latest` is generally disallowed
```suggestion
  go = go_1_27;
```
