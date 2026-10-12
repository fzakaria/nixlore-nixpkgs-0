From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver10: init at 10.2.1
Date: Mon, 12 Oct 2026 08:52:03 +0000
Message-ID: <474177.rc4246201049@nixpkgs.nixlore.dev>
In-Reply-To: <474177.patch.d8160dd37f70@nixpkgs.nixlore.dev>
References: <474177@nixpkgs.nixlore.dev> <474177.patch.d8160dd37f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474177#discussion_r4246201049
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trafficserver10/package.nix b/pkgs/by-name/tr/trafficserver10/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +  libmaxminddb,
> +  # optional features
> +  enableWCCP ? true,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "trafficserver10";
> +  version = "10.2.0-rc1";

i guess 10.2.0 is also tagged? https://github.com/apache/trafficserver/releases/tag/10.2.0 i guess this could be updated
