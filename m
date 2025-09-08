From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onyx: init at 2.0.12
Date: Mon, 08 Sep 2025 00:23:38 +0000
Message-ID: <440913.rc2328913277@nixpkgs.nixlore.dev>
In-Reply-To: <440913.patch.f004867c7f81@nixpkgs.nixlore.dev>
References: <440913@nixpkgs.nixlore.dev> <440913.patch.f004867c7f81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440913#discussion_r2328913277
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onyx/package.nix b/pkgs/by-name/on/onyx/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  fetchFromGitHub,
> +  flutter,

```suggestion
  flutter332,
```
or flutter335
Specifying a version is required.
https://github.com/NixOS/nixpkgs/blob/464137e82d6da4490332a132bc9b842cd3d30b7b/doc/languages-frameworks/dart.section.md#flutter-applications-ssec-dart-flutter
