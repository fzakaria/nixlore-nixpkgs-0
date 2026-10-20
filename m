From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Tue, 20 Oct 2026 13:17:55 +0000
Message-ID: <552820.rc4325384851@nixpkgs.nixlore.dev>
In-Reply-To: <552820.r5585554586@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev> <552820.r5585554586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820#discussion_r4325384851
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxer-canary/package.nix b/pkgs/by-name/fl/fluxer-canary/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  libappindicator,
> +  libnotify,
> +  speechd-minimal,
> +}:
> +
> +let
> +  pname = "fluxer-canary";
> +  version = "2026.814.215154";

This is unfortunately out of date already/again. Had to bump to `2026.1018.223341` to test.
