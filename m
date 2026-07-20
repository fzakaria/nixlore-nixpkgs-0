From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] extera-next: init at unstable-2026-07-17
Date: Mon, 20 Jul 2026 07:40:11 +0000
Message-ID: <543540.rc3612673609@nixpkgs.nixlore.dev>
In-Reply-To: <543540.patch.8b75215ec9c3@nixpkgs.nixlore.dev>
References: <543540@nixpkgs.nixlore.dev> <543540.patch.8b75215ec9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543540#discussion_r3612673609
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extera-next/package.nix b/pkgs/by-name/ex/extera-next/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +  libwebrtc = fetchzip {
> +    url = "https://github.com/flutter-webrtc/flutter-webrtc/releases/download/v1.4.0/libwebrtc.zip";
> +    sha256 = "sha256-OvqUF6RuytDorJE+C58EnIxPHfcphs8iPiPjt7SDrU0=";
> +  };
> +in
> +flutter341.buildFlutterApplication (
> +  rec {

`finalAttrs:` is preferred
