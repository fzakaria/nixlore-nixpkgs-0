From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lolcrab: init at 0.4.1
Date: Tue, 27 Oct 2026 20:55:19 +0000
Message-ID: <579720.rc4394041958@nixpkgs.nixlore.dev>
In-Reply-To: <579720.patch.f4ba6839455b@nixpkgs.nixlore.dev>
References: <579720@nixpkgs.nixlore.dev> <579720.patch.f4ba6839455b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579720#discussion_r4394041958
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lolcrab/package.nix b/pkgs/by-name/lo/lolcrab/package.nix
> @@ -0,0 +1,17 @@
> +{
> +  pkgs,

Typically we don't take `pkgs` as an input, and instead would take `rustPlatform, fetchFromGitHub,` etc.
