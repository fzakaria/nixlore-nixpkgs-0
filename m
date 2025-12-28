From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Sun, 28 Dec 2025 18:10:49 +0000
Message-ID: <473065.rc2649847363@nixpkgs.nixlore.dev>
In-Reply-To: <473065.rc2639132642@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.rc2639132642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2649847363
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tuliprox.nix b/nixos/modules/services/web-apps/tuliprox.nix
> @@ -60,7 +60,7 @@ in
>            }
>            {
>              name = "not_low_resolution";
> -            value = "NOT (Title ~ \"(?i).*\(360p|240p\).*\")";
> +            value = "NOT (Title ~ \"(?i).*\\(360p|240p\\).*\")";

I removed the escape here.
