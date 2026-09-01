From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] letos: rename from sqlitestudio at 4.0.3
Date: Tue, 01 Sep 2026 08:41:20 +0000
Message-ID: <556040.rc3902339066@nixpkgs.nixlore.dev>
In-Reply-To: <556040.patch.a38f0fad2171@nixpkgs.nixlore.dev>
References: <556040@nixpkgs.nixlore.dev> <556040.patch.a38f0fad2171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556040#discussion_r3902339066
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -66,6 +66,8 @@
>  - `services.mysql` now sets `root@localhost` authentication to `auth_socket` when used with `mysql` or `percona-server`.
>    Existing deployments will also be adjusted if possible. See the [security advisory GHSA-6qxx-6rg8-c4p8](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-6qxx-6rg8-c4p8) for more information.
>  
> +- `sqlitestudio` has been renamed to `letos` to reflect upstream changes. See [Letos: Name rebranding](https://github.com/pawelsalawa/letos/issues/5441) for more information.

Could you add aliases for `sqlitestudio{,-plugins}` in `pkgs/top-level/aliases.nix`? Thanks a lot!
