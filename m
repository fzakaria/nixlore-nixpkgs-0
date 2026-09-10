From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windscribe: init at 2.24.13
Date: Thu, 10 Sep 2026 16:27:00 +0000
Message-ID: <560735.rc3981267265@nixpkgs.nixlore.dev>
In-Reply-To: <560735.patch.0d1eda764b28@nixpkgs.nixlore.dev>
References: <560735@nixpkgs.nixlore.dev> <560735.patch.0d1eda764b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560735#discussion_r3981267265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windscribe/package.nix b/pkgs/by-name/wi/windscribe/package.nix
> @@ -0,0 +1,433 @@
> [...]
> +    owner = "Windscribe";
> +    repo = "ws-vcpkg-registry";
> +    rev = "ef9b1277cc637891ca2b17638e21aa5d71f8f379";
> +    hash = "sha256-ZjXPjt1Hv8lXB39v6c50OAfnosKUdpHuzgnbt7d0SUE=";
> +  };
> +
> +  # 1. Skyr URL
> +  skyr-url = stdenv.mkDerivation {

Should this not be its own package?
