From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenmonitor: change upstream to fix gcc15 compilation
Date: Wed, 21 Jan 2026 16:29:42 +0000
Message-ID: <476852.rc2713365560@nixpkgs.nixlore.dev>
In-Reply-To: <476852.patch.8a7194aaaa96@nixpkgs.nixlore.dev>
References: <476852@nixpkgs.nixlore.dev> <476852.patch.8a7194aaaa96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476852#discussion_r2713365560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenmonitor/package.nix b/pkgs/by-name/ze/zenmonitor/package.nix
> @@ -11,11 +11,11 @@ stdenv.mkDerivation rec {
>    pname = "zenmonitor";
>    version = "unstable-2024-12-19";

This probably needs to be adjusted
