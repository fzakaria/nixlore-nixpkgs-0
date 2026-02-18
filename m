From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] go,buildGoModule: 1.25 -> 1.26; go_1_24,buildGo124Module: remove
Date: Wed, 18 Feb 2026 07:31:01 +0000
Message-ID: <490142.rc2820776394@nixpkgs.nixlore.dev>
In-Reply-To: <490142.rc2819133533@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev> <490142.rc2819133533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142#discussion_r2820776394
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-create-agent/package.nix b/pkgs/by-name/ar/arduino-create-agent/package.nix
> @@ -36,5 +36,6 @@ buildGo124Module rec {
>      changelog = "https://github.com/arduino/arduino-create-agent/releases/tag/${version}";
>      license = lib.licenses.agpl3Plus;
>      maintainers = with lib.maintainers; [ kilimnik ];
> +    broken = true;

The changes are mostly scripted and I really don't want to touch every single package by hand. The commit message has the reason for marking it broken. I'll try to update the script to include a comment for the next switch.
