From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Sat, 14 Nov 2026 21:48:06 +0000
Message-ID: <587973.rc4575779006@nixpkgs.nixlore.dev>
In-Reply-To: <587973.patch.4be993faed5a@nixpkgs.nixlore.dev>
References: <587973@nixpkgs.nixlore.dev> <587973.patch.4be993faed5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587973#discussion_r4575779006
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -50,7 +62,7 @@ let
>            --frozen-lockfile \
>            --ignore-scripts \
>            --no-progress \
> -          --os="*"
> +          --os="${installOs}"

Do we need to explicitly set that flag or could we just remove it?
