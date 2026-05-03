From: "shaunren" <shaunren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinyauth: add enableUnixSocket option
Date: Sun, 03 May 2026 21:27:24 +0000
Message-ID: <516128.rc3178796418@nixpkgs.nixlore.dev>
In-Reply-To: <516128.patch.cdeb027c6969@nixpkgs.nixlore.dev>
References: <516128@nixpkgs.nixlore.dev> <516128.patch.cdeb027c6969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516128#discussion_r3178796418
X-GitHub-Login: shaunren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tinyauth.nix b/nixos/modules/services/security/tinyauth.nix
> @@ -17,6 +17,7 @@ let
>      nameValuePair
>      optionalAttrs
>      types
> +    literalExpression

This line should be just above `maintainers` for lexicographical ordering.
