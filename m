From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logisim-ita: init at 2.16.2.0
Date: Fri, 25 Jul 2025 00:51:21 +0000
Message-ID: <428099.rc2229866000@nixpkgs.nixlore.dev>
In-Reply-To: <428099.patch.ce437b8a4f3f@nixpkgs.nixlore.dev>
References: <428099@nixpkgs.nixlore.dev> <428099.patch.ce437b8a4f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428099#discussion_r2229866000
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logisim-ita/package.nix b/pkgs/by-name/lo/logisim-ita/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "logisim-ita";
> +  version = "2.16.2.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Logisim-Ita/Logisim/releases/download/v${finalAttrs.version}/logisim-ita.jar";
> +    sha256 = "00ssgpjfc1psdp0hypfs9k4w8lmvs7xir93k6gy5wb749p4sixzb";

same as 16 line.
