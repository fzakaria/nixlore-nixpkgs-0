From: "OscarLezcano" <OscarLezcano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode: fix Linux outputHash
Date: Sun, 08 Nov 2026 13:49:00 +0000
Message-ID: <584721.rc4506439587@nixpkgs.nixlore.dev>
In-Reply-To: <584721.rc4505718128@nixpkgs.nixlore.dev>
References: <584721@nixpkgs.nixlore.dev> <584721.rc4505718128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584721#discussion_r4506439587
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -79,8 +79,9 @@ let
>  
>        outputHash =
>          if stdenv.hostPlatform.isLinux then
> -          "sha256-UOF9owEBSuVKX/hBhef7Wr4ymlNgTL21BiVBr+9a8Zo="
> +          "sha256-e8mDIxjjiSQ9AZEZJ6WL2FxrH62iX7WIwQnfvgFD3H0="
>          else if stdenv.hostPlatform.isDarwin then
> +	  # It likely needs replacing too, but I have no idea how to test it.

okay, thank
