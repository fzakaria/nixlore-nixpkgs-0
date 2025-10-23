From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudlet: 4.17.2 -> 4.19.1
Date: Thu, 23 Oct 2025 17:21:45 +0000
Message-ID: <451846.rc2456238830@nixpkgs.nixlore.dev>
In-Reply-To: <451846.patch.d8f52244e2dc@nixpkgs.nixlore.dev>
References: <451846@nixpkgs.nixlore.dev> <451846.patch.d8f52244e2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451846#discussion_r2456238830
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
> @@ -176,6 +169,7 @@ stdenv.mkDerivation rec {
>        felixalbrigtsen
>      ];
>      platforms = platforms.linux ++ platforms.darwin;
> +    broken = hostPlatform.isDarwin;

```suggestion
    broken = stdenv.hostPlatform.isDarwin;
```
