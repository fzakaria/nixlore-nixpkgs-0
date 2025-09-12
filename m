From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2htmlex: init at 0.18.8.rc1
Date: Fri, 12 Sep 2025 11:37:49 +0000
Message-ID: <433307.rc2343930216@nixpkgs.nixlore.dev>
In-Reply-To: <433307.rc2343903210@nixpkgs.nixlore.dev>
References: <433307@nixpkgs.nixlore.dev> <433307.rc2343903210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433307#discussion_r2343930216
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf2htmlex/poppler.nix b/pkgs/by-name/pd/pdf2htmlex/poppler.nix
> @@ -0,0 +1,87 @@
> [...]
> +  openjpeg,
> +  zlib,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "poppler-${finalAttrs.version}-static";
> +  # Follow https://github.com/pdf2htmlEX/pdf2htmlEX/blob/v0.18.8.rc1/buildScripts/versionEnvs#L11
> +  version = "0.89.0";

just waiting for a pdf2htmlex 's new release. It has been actively maintaind these days. But no idea about still not publish a new release.
