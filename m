From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swgp-go: init at 1.8.0-0-unstable-2026-01-18
Date: Mon, 19 Jan 2026 08:15:27 +0000
Message-ID: <481372.rc2703694605@nixpkgs.nixlore.dev>
In-Reply-To: <481372.patch.167e308057c5@nixpkgs.nixlore.dev>
References: <481372@nixpkgs.nixlore.dev> <481372.patch.167e308057c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481372#discussion_r2703694605
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swgp-go/package.nix b/pkgs/by-name/sw/swgp-go/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    "swgpgo_nopprof"
> +  ];
> +
> +  # Tests try to do DNS lookups
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Simple WireGuard proxy with minimal overhead for WireGuard traffic.";

```suggestion
    description = "Simple WireGuard proxy with minimal overhead for WireGuard traffic";
```
