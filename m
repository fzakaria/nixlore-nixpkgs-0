From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Fri, 16 Oct 2026 17:11:15 +0000
Message-ID: <569770.rc4297257304@nixpkgs.nixlore.dev>
In-Reply-To: <569770.rc4288387061@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.rc4288387061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4297257304
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -31,23 +32,24 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    __structuredAttrs = true;
>    strictDeps = true;
>  
> -  # The musl prebuilts ship libc.musl-*.so.1 SONAMEs that autoPatchelfHook can't
> -  # resolve on glibc systems. They aren't loaded at runtime on the host libc anyway.

Not intentional; it was an artifact of back-and-forth from the earlier refactoring. Restored the comment.
