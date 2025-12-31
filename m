From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amphetype: modernize
Date: Wed, 31 Dec 2025 13:30:35 +0000
Message-ID: <475600.rc2655407184@nixpkgs.nixlore.dev>
In-Reply-To: <475600.rc2655403958@nixpkgs.nixlore.dev>
References: <475600@nixpkgs.nixlore.dev> <475600.rc2655403958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475600#discussion_r2655407184
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amphetype/package.nix b/pkgs/by-name/am/amphetype/package.nix
> @@ -1,7 +1,7 @@
>  {
> +  lib,

No strict convention, just common preference that lib comes as first argumet for better readability
