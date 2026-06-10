From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control-headless: init at 1.30.3
Date: Wed, 10 Jun 2026 00:48:32 +0000
Message-ID: <522225.rc3384746204@nixpkgs.nixlore.dev>
In-Reply-To: <522225.patch.0eaee353c729@nixpkgs.nixlore.dev>
References: <522225@nixpkgs.nixlore.dev> <522225.patch.0eaee353c729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522225#discussion_r3384746204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1588,7 +1588,7 @@ mapAliases {
>    onscripter-en = throw "onscripter-en has been removed due to lack of maintenance in both upstream and Nixpkgs; onscripter is available instead"; # Added 2025-10-17
>    onthespot = throw "onethespot has been removed due to lack of upstream maintenance"; # Added 2025-09-26
>    opae = throw "opae has been removed because it has been marked as broken since June 2023."; # Added 2025-10-11
> -  open-stage-control = throw "'open-stage-control' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-05-04
> +  open-stage-control = throw "'open-stage-control' has been removed due to being broken for more than a year consider using open-stage-control-headless instead; see RFC 180"; # Added 2026-05-04

```suggestion
  open-stage-control = throw "'open-stage-control' has been removed due to being broken for more than a year; see RFC 180. Consider using open-stage-control-headless instead."; # Added 2026-05-04
```
