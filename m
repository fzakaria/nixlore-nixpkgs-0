From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grayjay: unvendor CEF and fix aarch64-linux
Date: Thu, 24 Sep 2026 19:35:45 +0000
Message-ID: <566601.rc4097674494@nixpkgs.nixlore.dev>
In-Reply-To: <566601.patch.935bb8180f35@nixpkgs.nixlore.dev>
References: <566601@nixpkgs.nixlore.dev> <566601.patch.935bb8180f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566601#discussion_r4097674494
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -54,13 +54,15 @@ let
> [...]
>      repo = "Grayjay.Desktop";
>      tag = version;
> -    hash = "sha256-dhXUjj9x8v1bfHLPxNtcysj/eKeT3kkSeVuX6PKoykE=";
>      fetchSubmodules = true;
> -    fetchLFS = true;
> -  };
> -  justcefNative = fetchurl {
> -    url = "https://static.grayjay.app/justcef/1/JustCefNative-linux-x64.zip";

This is what caused the aarch64 failure btw
