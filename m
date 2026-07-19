From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msnap: init at 0.6.1
Date: Sun, 19 Jul 2026 07:26:06 +0000
Message-ID: <543252.rc3610109310@nixpkgs.nixlore.dev>
In-Reply-To: <543252.rc3609267042@nixpkgs.nixlore.dev>
References: <543252@nixpkgs.nixlore.dev> <543252.rc3609267042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543252#discussion_r3610109310
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msnap/package.nix b/pkgs/by-name/ms/msnap/package.nix
> @@ -0,0 +1,95 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  makeBinaryWrapper,

switched to `makewrapper`. the perf gain from `makebinarywrapper` wasn't meaningful for a human-invoked cli, not worth the extra build dependency.
