From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] home-assistant: 2026.9.0 -> 2026.9.1
Date: Sun, 06 Sep 2026 17:28:13 +0000
Message-ID: <560380.rc3944708854@nixpkgs.nixlore.dev>
In-Reply-To: <560380.rc3944463470@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev> <560380.rc3944463470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380#discussion_r3944708854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openccu-loom-client/default.nix b/pkgs/development/python-modules/openccu-loom-client/default.nix
> @@ -3,43 +3,45 @@
>    aiohttp,
>    buildPythonPackage,
>    fetchFromGitHub,
> +  gitMinimal,
>    lib,
> -  openccu-loom-types,

Ups, I only got to it now when you already pushed it.
