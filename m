From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui-ng: fix tests with cmocka 2
Date: Mon, 12 Jan 2026 19:13:17 +0000
Message-ID: <478521.rc2683550942@nixpkgs.nixlore.dev>
In-Reply-To: <478521.patch.ec6d5ab183ed@nixpkgs.nixlore.dev>
References: <478521@nixpkgs.nixlore.dev> <478521.patch.ec6d5ab183ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478521#discussion_r2683550942
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libui-ng/package.nix b/pkgs/by-name/li/libui-ng/package.nix
> @@ -23,6 +23,9 @@ stdenv.mkDerivation {
>  
>    patches = [
>      ./darwin-no-universal.patch
> +
> +    # https://github.com/libui-ng/libui-ng/pull/348
> +    ./0001-Remove-cm_print_error-declaration.patch

Using fetchpatch(2) is preferred for this, I'd say.
