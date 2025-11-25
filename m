From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: fetch stdio patch to fix systemd procfs interactions
Date: Tue, 25 Nov 2025 14:23:17 +0000
Message-ID: <464534.rc2560180539@nixpkgs.nixlore.dev>
In-Reply-To: <464534.patch.cd80e2645862@nixpkgs.nixlore.dev>
References: <464534@nixpkgs.nixlore.dev> <464534.patch.cd80e2645862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464534#discussion_r2560180539
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
> @@ -3,6 +3,7 @@
>    stdenvNoLibc,
>    lib,
>    fetchurl,
> +  fetchpatch,

```suggestion
```
