From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undock: init at 0.10.0
Date: Fri, 28 Nov 2025 08:25:35 +0000
Message-ID: <465564.rc2570799743@nixpkgs.nixlore.dev>
In-Reply-To: <465564.rc2569886102@nixpkgs.nixlore.dev>
References: <465564@nixpkgs.nixlore.dev> <465564.rc2569886102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465564#discussion_r2570799743
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undock/package.nix b/pkgs/by-name/un/undock/package.nix
> @@ -0,0 +1,47 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule rec {

Thank you, where can I educate myself about the benefits of passing a function vs using `rec`?

Is using `rec` something to avoid unless absolutely necessary?
