From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fladder: init at 0.9.0
Date: Tue, 12 Aug 2025 01:28:33 +0000
Message-ID: <432313.rc2268360983@nixpkgs.nixlore.dev>
In-Reply-To: <432313.patch.842e2f772d70@nixpkgs.nixlore.dev>
References: <432313@nixpkgs.nixlore.dev> <432313.patch.842e2f772d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432313#discussion_r2268360983
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +let
> +  flutter = flutter332;
> +in
> +
> +flutter.buildFlutterApplication {
> +  pname = "fladder";
> +  version = "0.7.0-unstable-2025-06-12";

If you want to pin the latest, you can use their [nightly](https://github.com/DonutWare/Fladder/releases/tag/nightly) tag.  Also, why pin an old version?
