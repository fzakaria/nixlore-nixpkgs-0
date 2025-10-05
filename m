From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats.plist: init
Date: Sun, 05 Oct 2025 13:50:33 +0000
Message-ID: <448839.rc2404495125@nixpkgs.nixlore.dev>
In-Reply-To: <448839.rc2404486504@nixpkgs.nixlore.dev>
References: <448839@nixpkgs.nixlore.dev> <448839.rc2404486504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448839#discussion_r2404495125
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1125,4 +1125,34 @@ optionalAttrs allowAliases aliases
> [...]
> +              float
> +              str
> +              path
> +              (attrsOf valueType)
> +              (listOf valueType)
> +            ])
> +            // {
> +              description = "Proper list value";

Let's change it to `Property list (plist)`.
