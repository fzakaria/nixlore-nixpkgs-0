From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.23.2 -> 1.28.0
Date: Mon, 20 Apr 2026 21:39:58 +0000
Message-ID: <501677.rc3113827627@nixpkgs.nixlore.dev>
In-Reply-To: <501677.rc2995213373@nixpkgs.nixlore.dev>
References: <501677@nixpkgs.nixlore.dev> <501677.rc2995213373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501677#discussion_r3113827627
X-GitHub-Login: eveeifyeve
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

Import `deno` then call it like this `deno.librusty_v8`. Overall it's a bad design to have more than one librusty_v8 IMHO.
