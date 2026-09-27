From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: enable rust support
Date: Sun, 27 Sep 2026 15:28:31 +0000
Message-ID: <567405.rc4115907366@nixpkgs.nixlore.dev>
In-Reply-To: <567405.rc4115407759@nixpkgs.nixlore.dev>
References: <567405@nixpkgs.nixlore.dev> <567405.rc4115407759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567405#discussion_r4115907366
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
> @@ -24,13 +33,17 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
>      repo = "wasi-libc";
>      tag = "wasi-sdk-${finalAttrs.version}";
>      hash = "sha256-iP/SFYvO8zQMwwbY4VvIboO+Kx195L9brpMq8cbsA7c=";

Fixed + re-tested. Thanks <3
