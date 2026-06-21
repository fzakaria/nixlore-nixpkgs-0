From: "zabenn" <zabenn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4_7: init at 4.7-stable
Date: Sun, 21 Jun 2026 23:53:35 +0000
Message-ID: <533148.rc3449251752@nixpkgs.nixlore.dev>
In-Reply-To: <533148.rc3442836674@nixpkgs.nixlore.dev>
References: <533148@nixpkgs.nixlore.dev> <533148.rc3442836674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533148#discussion_r3449251752
X-GitHub-Login: zabenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -675,8 +688,8 @@ let
>                  --replace-fail "Godot Engine" "Godot Engine ${
>                    lib.versions.majorMinor version + lib.optionalString withMono " (Mono)"
>                  }"
> -              cp icon.svg "$out/share/icons/hicolor/scalable/apps/godot.svg"
> -              cp icon.png "$out/share/icons/godot.png"
> +              cp misc/logo/icon.svg "$out/share/icons/hicolor/scalable/apps/godot.svg"

Good catch
