From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.git.lix: 2.96.0-pre-20260408_bc9fb560ac2d -> 2.97.0-pre-20261014_3c5f629014e9
Date: Thu, 15 Oct 2026 23:07:36 +0000
Message-ID: <574633.rc4289175073@nixpkgs.nixlore.dev>
In-Reply-To: <574633@nixpkgs.nixlore.dev>
References: <574633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574633#discussion_r4289175073
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
> @@ -21,9 +21,11 @@ assert lib.assertMsg (
>  assert lib.assertMsg (
>    lib.versionAtLeast version "2.92" -> cargoDeps != null
>  ) "`cargoDeps` must be set for Lix ≥ 2.92";
> +# Bound is 2.96.0, not 2.96. Nix sorts `2.96.0-pre*` after `2.96` and

Please drop the overly verbose comment.
