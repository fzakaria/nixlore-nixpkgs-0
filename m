From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bazel_7: 7.6.0 -> 7.7.1
Date: Sun, 17 May 2026 13:55:02 +0000
Message-ID: <506108.rc3254743915@nixpkgs.nixlore.dev>
In-Reply-To: <506108.patch.39a17ce95a9a@nixpkgs.nixlore.dev>
References: <506108@nixpkgs.nixlore.dev> <506108.patch.39a17ce95a9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506108#discussion_r3254743915
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
> @@ -69,7 +69,7 @@ buildBazelPackage {
>        rm -rv "$bazelOut"/external/host_platform
>      '';
>  
> -    hash = "sha256-ZjrXMQwxlaU5YGZtBZ+D2XBQHnOk+zV+a9cmkf3U5NU=";
> +    hash = lib.fakeHash; # "sha256-ZjrXMQwxlaU5YGZtBZ+D2XBQHnOk+zV+a9cmkf3U5NU=";

Why is this a fake hash?
