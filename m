From: "Sulroy" <Sulroy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddccontrol-db: 20260922 -> 20260928
Date: Thu, 01 Oct 2026 16:06:20 +0000
Message-ID: <568517.rc4157647473@nixpkgs.nixlore.dev>
In-Reply-To: <568517.rc4144135624@nixpkgs.nixlore.dev>
References: <568517@nixpkgs.nixlore.dev> <568517.rc4144135624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568517#discussion_r4157647473
X-GitHub-Login: Sulroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddccontrol-db/package.nix b/pkgs/by-name/dd/ddccontrol-db/package.nix
> @@ -6,24 +6,50 @@
> [...]
>    fetchFromGitHub,
> +  rustPlatform,
>  }:
> +let
> +  # Keep in sync with .ci/ddccontrol-dbgen.rev
> +  dbgenRev = "96f8e32e36a287fcfbe349a2553ec336f55e90d9";
> +
> +  ddccontrol-dbgen = rustPlatform.buildRustPackage (finalAttrs: {

I see, will push changes. I discover more and more of nix magic every single day.
Thanks again for taking the time to explain things.
