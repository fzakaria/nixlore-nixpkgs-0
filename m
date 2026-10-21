From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 21 Oct 2026 06:10:47 +0000
Message-ID: <547171.rc4333583945@nixpkgs.nixlore.dev>
In-Reply-To: <547171.r5595184723@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.r5595184723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r4333583945
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/secrets/default.nix b/nixos/modules/security/secrets/default.nix
> @@ -0,0 +1,346 @@
> [...]
> +              - hidden: A hidden text (e.g. password)
> +              - line: A single line of text
> +              - multiline: A multiline text
> +          '';
> +          type = enum [
> +            "hidden"
> +            "line"
> +            "multiline"

`multiline-hidden` is missing here
