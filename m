From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmware-updater: 0-unstable-2024-20-11 -> 0-unstable-2025-09-09
Date: Tue, 16 Sep 2025 09:08:52 +0000
Message-ID: <443371.rc2351604380@nixpkgs.nixlore.dev>
In-Reply-To: <443371.patch.76d929833de7@nixpkgs.nixlore.dev>
References: <443371@nixpkgs.nixlore.dev> <443371.patch.76d929833de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443371#discussion_r2351604380
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firmware-updater/package.nix b/pkgs/by-name/fi/firmware-updater/package.nix
> @@ -1,13 +1,12 @@
> [...]
> -  writeText,
> -  flutter329,
> +  flutter,
>    fetchFromGitHub,
>  }:
>  
> -flutter329.buildFlutterApplication rec {
> +flutter.buildFlutterApplication rec {

```suggestion
flutter335.buildFlutterApplication rec {
```
https://github.com/NixOS/nixpkgs/blob/1bc4de0728f2eb1602fc5cce4122f2e999bc9d35/doc/languages-frameworks/dart.section.md#flutter-applications-ssec-dart-flutter
