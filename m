From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudlet: 4.17.2 -> 4.19.1
Date: Thu, 23 Oct 2025 18:21:51 +0000
Message-ID: <451846.rc2456614511@nixpkgs.nixlore.dev>
In-Reply-To: <451846.patch.d8f52244e2dc@nixpkgs.nixlore.dev>
References: <451846@nixpkgs.nixlore.dev> <451846.patch.d8f52244e2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451846#discussion_r2456614511
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
> @@ -23,6 +22,7 @@
>    discord-rpc,
>    yajl,
>    withDiscordRpc ? false,
> +  fetchpatch,

```suggestion
```
My only nitpick left is with "fetchpatch," placement, may you please return it below "fetchFromGitHub,"? 😄
