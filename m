From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kazumi: 2.2.6 -> 2.3.9
Date: Sat, 10 Oct 2026 05:23:34 +0000
Message-ID: <566421.rc4236543621@nixpkgs.nixlore.dev>
In-Reply-To: <566421.patch.2fa2aab4af48@nixpkgs.nixlore.dev>
References: <566421@nixpkgs.nixlore.dev> <566421.patch.2fa2aab4af48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566421#discussion_r4236543621
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
> @@ -165,6 +197,9 @@ flutter.buildFlutterApplication {
>      mainProgram = "kazumi";
>      license = lib.licenses.gpl3Plus;
>      maintainers = with lib.maintainers; [ lonerOrz ];
> -    platforms = lib.platforms.linux;
> +    platforms = [
> +      "aarch64-linux"
> +      "x86_64-linux"
> +    ];

Then something like `lib.attrNames echDeps` could be used here.
