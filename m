From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: 20251110.0 -> 20260406.0
Date: Thu, 26 Mar 2026 12:20:16 +0000
Message-ID: <503624.rc2994496236@nixpkgs.nixlore.dev>
In-Reply-To: <503624.patch.194ff685cd1d@nixpkgs.nixlore.dev>
References: <503624@nixpkgs.nixlore.dev> <503624.patch.194ff685cd1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503624#discussion_r2994496236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
> @@ -10,9 +10,9 @@
>    glibc,
>  }:
>  
> -buildGoModule {
> +buildGo125Module {

20260316.0 contains https://github.com/google/gvisor/pull/12397 so 1.26 should work, no?
