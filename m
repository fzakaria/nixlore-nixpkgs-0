From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slskd: 0.24.5 -> 0.26.0
Date: Mon, 27 Jul 2026 20:12:15 +0000
Message-ID: <544340.rc3660575536@nixpkgs.nixlore.dev>
In-Reply-To: <544340.patch.918cd8f1706c@nixpkgs.nixlore.dev>
References: <544340@nixpkgs.nixlore.dev> <544340.patch.918cd8f1706c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544340#discussion_r3660575536
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -123,6 +123,7 @@
>  
>  - `services.plantuml-server.packages.jetty` now supports `jetty_12`, it no longer supports `jetty_11`.
>  
> +- `slskd` has been updated to v0.25.0, which includes breaking changes to `global` option renamed to `transfers`. Please review the [changelog](https://github.com/slskd/slskd/releases#release-0.25.0).

```suggestion
- `slskd` has been updated to v0.25.0, which renames the `global` option to `transfers`. Please review the [changelog](https://github.com/slskd/slskd/releases#release-0.25.0).
```
