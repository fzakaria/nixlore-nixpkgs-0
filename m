From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Thu, 15 Oct 2026 21:19:05 +0000
Message-ID: <569770.rc4288387061@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.7d2433b44fed@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.7d2433b44fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4288387061
X-GitHub-Login: MattSturgeon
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

Was this comment removed intentionally, or is it an artifact of back-and-forth on the PR's direction?
