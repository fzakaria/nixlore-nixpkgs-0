From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: 2.8.3 -> 2.9.2
Date: Fri, 10 Jul 2026 07:49:43 +0000
Message-ID: <539847.rc3557237987@nixpkgs.nixlore.dev>
In-Reply-To: <539847.patch.51d3788b0811@nixpkgs.nixlore.dev>
References: <539847@nixpkgs.nixlore.dev> <539847.patch.51d3788b0811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539847#discussion_r3557237987
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -159,6 +159,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--skip=node_unit_tests::net_test"
>      "--skip=node_unit_tests::tls_test"
>      "--skip=npm::lock_file_lock_write"
> +    "--skip=happy_eyeballs::tests::test_parallel_second_wins"

what on earth is `happy_eyeballs` lol
