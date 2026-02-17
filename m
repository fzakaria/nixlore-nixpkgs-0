From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] go,buildGoModule: 1.25 -> 1.26; go_1_24,buildGo124Module: remove
Date: Tue, 17 Feb 2026 21:18:19 +0000
Message-ID: <490142.rc2819133533@nixpkgs.nixlore.dev>
In-Reply-To: <490142@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142#discussion_r2819133533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-create-agent/package.nix b/pkgs/by-name/ar/arduino-create-agent/package.nix
> @@ -36,5 +36,6 @@ buildGo124Module rec {
>      changelog = "https://github.com/arduino/arduino-create-agent/releases/tag/${version}";
>      license = lib.licenses.agpl3Plus;
>      maintainers = with lib.maintainers; [ kilimnik ];
> +    broken = true;

Please add a comment why we marked this broken
