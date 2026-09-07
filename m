From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: 2.1.0 -> 2.1.6.2
Date: Mon, 07 Sep 2026 23:23:10 +0000
Message-ID: <557448.rc3953102491@nixpkgs.nixlore.dev>
In-Reply-To: <557448.patch.f817e32dfee4@nixpkgs.nixlore.dev>
References: <557448@nixpkgs.nixlore.dev> <557448.patch.f817e32dfee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557448#discussion_r3953102491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
> @@ -12,11 +14,12 @@
> [...]
> +  flutter = flutter347;
>    srcInfo = lib.importJSON ./src-info.json;
>    description = "Third-party Bilibili client developed in Flutter";
> -  version = "2.1.0";
> +  version = "2.1.2.1";
>  in
> -flutter344.buildFlutterApplication {
> +flutter347.buildFlutterApplication {

```suggestion
flutter.buildFlutterApplication {
```
