From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: disable libcxx hardening flags
Date: Wed, 19 Nov 2025 20:48:01 +0000
Message-ID: <463199.rc2543525554@nixpkgs.nixlore.dev>
In-Reply-To: <463199.patch.a55e7e1073f0@nixpkgs.nixlore.dev>
References: <463199@nixpkgs.nixlore.dev> <463199.patch.a55e7e1073f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463199#discussion_r2543525554
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/cc.nix b/pkgs/development/compilers/zig/cc.nix
> @@ -20,6 +20,10 @@ runCommand "zig-cc-${zig.version}"
>      passthru = {
>        isZig = true;
>        inherit targetPrefix;
> +      hardeningUnsupportedFlags = [
> +        "libcxxhardeningfast"
> +        "libcxxhardeningfast"

Unnecessary duplicate line.
