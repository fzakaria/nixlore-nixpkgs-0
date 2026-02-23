From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: refactor and move to pkgs/by-name
Date: Mon, 23 Feb 2026 22:56:17 +0000
Message-ID: <491903.rc2843493333@nixpkgs.nixlore.dev>
In-Reply-To: <491903.patch.ed82dd614128@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev> <491903.patch.ed82dd614128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903#discussion_r2843493333
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icinga2-agent/package.nix b/pkgs/by-name/ic/icinga2-agent/package.nix
> @@ -0,0 +1,8 @@
> +{ icinga2 }:

Note: this breaks overridability, for example `icinga2-agent.override { withMysql = true; }`.
As a workaround people can override `icinga2` instead, but I don't think many people actually overrode this package.
