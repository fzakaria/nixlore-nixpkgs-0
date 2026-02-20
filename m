From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update gomuks-web (0.2025.11-unstable-2025-11-01 -> 0.2602.0)
Date: Fri, 20 Feb 2026 21:59:15 +0000
Message-ID: <492524.rc2835266214@nixpkgs.nixlore.dev>
In-Reply-To: <492524.patch.4440d8c9d232@nixpkgs.nixlore.dev>
References: <492524@nixpkgs.nixlore.dev> <492524.patch.4440d8c9d232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492524#discussion_r2835266214
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
> @@ -6,57 +6,73 @@
> [...]
> -    npmDepsHash = "sha256-4Ir4uq9Hg6Hwj21P/H7xWdVPzYrDrXiouEtjnLJj4Ko=";
> +    rev = "5b3942a75ccf3dcf244d0e7e5f8e02896b86bbda";
>  
>    in
>    {
>      pname = "gomuks-web";
> -    version = "${ver}-unstable-${revDate}";
> +    version = "0.2602.0";

Shouldn't we call this version `26.02`? The release page and repology sure seem to call it that.
