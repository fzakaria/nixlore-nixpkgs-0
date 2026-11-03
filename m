From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tailscale: 1.104.4 -> 1.104.5
Date: Tue, 03 Nov 2026 07:38:11 +0000
Message-ID: <582547.rc4452004412@nixpkgs.nixlore.dev>
In-Reply-To: <582547.patch.b0f19a9bff74@nixpkgs.nixlore.dev>
References: <582547@nixpkgs.nixlore.dev> <582547.patch.b0f19a9bff74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582547#discussion_r4452004412
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
> @@ -27,7 +27,7 @@
>  
>  buildGo127Module (finalAttrs: {
>    pname = "tailscale";
> -  version = "1.104.4";
> +  version = "1.104.5";

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582547`
Commit: `138beb2723f2881f8556a461112ec72962bb758b`

---
### `aarch64-linux`

  ✅ 4 packages built:

- tailscale-gitops-pusher
- tailscale-nginx-auth
- tailscale
- trayscale
