From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Sun, 18 Oct 2026 12:14:14 +0000
Message-ID: <569770.rc4306969719@nixpkgs.nixlore.dev>
In-Reply-To: <569770.rc4305885985@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.rc4305885985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4306969719
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -4,14 +4,15 @@
> [...]
>    models-dev,
>    nodejs,
>    nix-update-script,
>    ripgrep,
>    sysctl,
> -  installShellFiles,
>    versionCheckHook,
> +  wayland,

Use on macOS is already limited via `lib.optionalString stdenv.hostPlatform.isLinux`
