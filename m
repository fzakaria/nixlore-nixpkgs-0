From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Sun, 18 Oct 2026 08:14:57 +0000
Message-ID: <569770.rc4306302894@nixpkgs.nixlore.dev>
In-Reply-To: <569770.rc4305885985@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.rc4305885985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4306302894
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

The closure size of wayland is around 500 KiB, or 2.6 MiB if you count non-glibc dependencies. Not sure if this dependency requires any extra care hence unless there's specific concerns here?
