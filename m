From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: remove usage of mkYarnPackage, modernize
Date: Mon, 24 Nov 2025 18:56:37 +0000
Message-ID: <463630.rc2557367505@nixpkgs.nixlore.dev>
In-Reply-To: <463630.rc2557186646@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev> <463630.rc2557186646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630#discussion_r2557367505
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -118,8 +114,8 @@ mkYarnPackage rec {
>        A Synapse module is also available to apply the same rulesets the bot
>        uses across an entire homeserver.
>      '';
> -    license = licenses.afl3;
> -    maintainers = with maintainers; [ RorySys ];
> +    license = lib.licenses.afl3;

True, but I felt better safe than sorry, and sadly the manual does not give guidance on what licenses to include or not. The only other repo that has draupnir listed on repology is the AUR, which also includes all 4 licenses.
