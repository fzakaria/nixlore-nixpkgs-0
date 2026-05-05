From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: run tests only for linux platform
Date: Tue, 05 May 2026 09:23:41 +0000
Message-ID: <515335.rc3187336945@nixpkgs.nixlore.dev>
In-Reply-To: <515335.rc3177839745@nixpkgs.nixlore.dev>
References: <515335@nixpkgs.nixlore.dev> <515335.rc3177839745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515335#discussion_r3187336945
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/default.nix b/nixos/tests/rancher/default.nix
> @@ -90,7 +90,7 @@ let
>          path:
>          lib.mapAttrs (
>            name: package:
> -          runTest {
> +          runTestOn lib.platforms.linux {

True, other tests do it also like that.
