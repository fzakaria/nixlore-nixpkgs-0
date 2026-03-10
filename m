From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7_0: Init at 7.0.0
Date: Tue, 10 Mar 2026 21:36:48 +0000
Message-ID: <461231.rc2914618352@nixpkgs.nixlore.dev>
In-Reply-To: <461231.patch.fb465265edb4@nixpkgs.nixlore.dev>
References: <461231@nixpkgs.nixlore.dev> <461231.patch.fb465265edb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461231#discussion_r2914618352
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/7.0.nix b/pkgs/tools/misc/graylog/7.0.nix
> @@ -0,0 +1,10 @@
> +{ callPackage, lib, ... }:
> +let
> +  buildGraylog = callPackage ./graylog.nix { };
> +in
> +buildGraylog {
> +  version = "7.0.0";

can you upgrade to 7.0.5?
