From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.playwright: 1.56.0 -> 1.57.0
Date: Wed, 17 Dec 2025 06:19:16 +0000
Message-ID: <471184.rc2625746546@nixpkgs.nixlore.dev>
In-Reply-To: <471184.patch.1e1da486b2f7@nixpkgs.nixlore.dev>
References: <471184@nixpkgs.nixlore.dev> <471184.patch.1e1da486b2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471184#discussion_r2625746546
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
> @@ -30,8 +30,8 @@ let
>        stripRoot = false;
>        hash =
>          {
> -          x86_64-linux = "sha256-khYVM0jocno97lV8mRH71WHzopIjnq3eX/PD1kQuZnE=";
> -          aarch64-linux = "sha256-1G0UAIFmBcij0EXq1VVxvku5iQmGGWvQxdBT+zRW0ZM=";

Issue fixed by: #470230
