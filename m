From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retoswap: init at 1.2.2
Date: Sat, 03 Jan 2026 19:24:19 +0000
Message-ID: <476674.rc2659099729@nixpkgs.nixlore.dev>
In-Reply-To: <476674.patch.d2e0c572bed9@nixpkgs.nixlore.dev>
References: <476674@nixpkgs.nixlore.dev> <476674.patch.d2e0c572bed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476674#discussion_r2659099729
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retoswap/package.nix b/pkgs/by-name/re/retoswap/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    };
> +  };
> +
> +  src = pkgs.fetchurl srcs.${pkgs.stdenv.hostPlatform.system};
> +
> +  icon = pkgs.fetchurl {
> +    url = "https://retoswap.com/images/webclip.png";
> +    sha256 = "09nff68v63mki49a4l85j11qrq6cks3zkfqnacilrl7zl8s2g79f";

Please use `hash = "sha256-..."` instead of `sha256` (also applies above)
