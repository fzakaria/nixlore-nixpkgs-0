From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icat: init at 0.5
Date: Sat, 22 Aug 2026 09:12:04 +0000
Message-ID: <553835.rc3835686672@nixpkgs.nixlore.dev>
In-Reply-To: <553835.patch.56cda5d65ee8@nixpkgs.nixlore.dev>
References: <553835@nixpkgs.nixlore.dev> <553835.patch.56cda5d65ee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553835#discussion_r3835686672
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icat/package.nix b/pkgs/by-name/ic/icat/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "icat";
> +  version = "0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "atextor";
> +    repo = "icat";
> +    rev = "5d04cc2f14f81016b522865bc764f042db22ee81";

Use the tag instead, with finalAttrs pattern: `tag = "v${finalAttrs.version}";`
