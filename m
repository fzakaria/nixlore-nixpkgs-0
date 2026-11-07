From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vencord: 1.15.13 -> 1.15.16
Date: Sat, 07 Nov 2026 15:46:27 +0000
Message-ID: <584497.rc4502553094@nixpkgs.nixlore.dev>
In-Reply-To: <584497.patch.1891631c6df2@nixpkgs.nixlore.dev>
References: <584497@nixpkgs.nixlore.dev> <584497.patch.1891631c6df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584497#discussion_r4502553094
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
> @@ -22,32 +22,23 @@ let
> [...]
>      owner = "Vendicated";
>      repo = "Vencord";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-YuzFkZafNJ0brt2S3gg+pm6xYXZEAjBkDH76cb0dmd8=";
> +    hash = "sha256-aUJubLJpyLAZWiOezqFxPY6oVPgWVPQpajFqrJvrO9U=";
>    };
>  
> -  patches = [ ./fix-deps.patch ];

note from original PR: I forgot to remove the patch file itself, see https://github.com/NixOS/nixpkgs/pull/584543 (and ~~its future backport~~ #584986)
