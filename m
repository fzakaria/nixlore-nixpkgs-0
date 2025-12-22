From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Mon, 22 Dec 2025 08:54:15 +0000
Message-ID: <473065.rc2639124137@nixpkgs.nixlore.dev>
In-Reply-To: <473065.patch.127761a03265@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.patch.127761a03265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2639124137
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -518,7 +518,7 @@ in
>                  try_files $uri @rewrite;
>                '';
>              };
> -            "~ ^(/[a-z\-]+)?/system/files/" = {
> +            "~ ^(/[a-z\\-]+)?/system/files/" = {

CC @OulipianSummer can you please state the intended semantics for this?
