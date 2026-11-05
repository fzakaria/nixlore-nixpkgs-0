From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 05 Nov 2026 16:53:49 +0000
Message-ID: <547171.rc4483372093@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc4333583945@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc4333583945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r4483372093
X-GitHub-Login: prescientmoon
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

Marking this as resolved, since prompt types have been removed altogether. The user is now expected to use separate backends for the different behaviors.
