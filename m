From: "Anton-4" <Anton-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc: alpha4 -> nightly-2026-11-09-9e85de7
Date: Tue, 10 Nov 2026 19:30:11 +0000
Message-ID: <564994.rc4529526638@nixpkgs.nixlore.dev>
In-Reply-To: <564994.patch.16023b7c0ee1@nixpkgs.nixlore.dev>
References: <564994@nixpkgs.nixlore.dev> <564994.patch.16023b7c0ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564994#discussion_r4529526638
X-GitHub-Login: Anton-4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/build.zig.zon.nix b/pkgs/by-name/ro/roc/build.zig.zon.nix
> @@ -0,0 +1,87 @@
> [...]
> +}:
> +
> +let
> +  rocDeps = {
> +    x86_64-linux = {
> +      name = "N-V-__8AAFRVFhloG5rlb8GkGn4-7ays_ZfWOq4W_pi1ETcU";
> +      path = fetchzip {
> +        url = "https://github.com/roc-lang/roc-bootstrap/releases/download/zig-0.17.0/x86_64-linux-musl.tar.xz";

Pretty sure this is compatible with zig 0.17.1. I retested on all three systems listed in the PR description.
