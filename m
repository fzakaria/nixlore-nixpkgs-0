From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.23.2 -> 1.28.0
Date: Mon, 20 Apr 2026 15:09:41 +0000
Message-ID: <501677.rc3111669870@nixpkgs.nixlore.dev>
In-Reply-To: <501677.rc2995213373@nixpkgs.nixlore.dev>
References: <501677@nixpkgs.nixlore.dev> <501677.rc2995213373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501677#discussion_r3111669870
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
> @@ -1,17 +1,24 @@
> [...]
>    protobuf,
>    openssl,
> +  cacert,
>    writableTmpDirAsHomeHook,
> +  versionCheckHook,
>    nix-update-script,
>    llvmPackages,
> +  librusty_v8 ? callPackage ./librusty_v8.nix {

@Eveeifyeve could you share the implementation you have in mind? The pattern I chose is used by quite a few packages in nixpkgs, including `deno`, `codex`, and `spacetimedb`.
