From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: add extraContainerdSettings option
Date: Wed, 01 Apr 2026 11:11:55 +0000
Message-ID: <503613.rc3021401254@nixpkgs.nixlore.dev>
In-Reply-To: <503613.patch.c601b28a1210@nixpkgs.nixlore.dev>
References: <503613@nixpkgs.nixlore.dev> <503613.patch.c601b28a1210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503613#discussion_r3021401254
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/default.nix b/nixos/tests/rancher/default.nix
> @@ -99,6 +99,7 @@ let
>      {
>        auto-deploy = mkTests ./auto-deploy.nix;
>        configuration = mkTests ./configuration.nix;
> +      extra-containerd-settings = mkTests ./extra-containerd-settings.nix;

There's been efforts to deduplicate K3s/RKE2 tests in the past (see #476577), if possible this should be integrated into the configuration test rather than being its own separate thing
