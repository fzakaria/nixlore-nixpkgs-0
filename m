From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Fri, 08 Aug 2025 18:17:20 +0000
Message-ID: <432035.rc2263726845@nixpkgs.nixlore.dev>
In-Reply-To: <432035@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#discussion_r2263726845
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor-agent/package.nix b/pkgs/by-name/cu/cursor-agent/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +let
> +  inherit (stdenv) hostPlatform;
> +  version = "2025.08.08-f57cb59";
> +
> +  sources = {
> +    x86_64-linux = fetchurl {
> +      url = "https://downloads.cursor.com/lab/${version}/linux/x64/agent-cli-package.tar.gz";
> +      hash = "sha256-AwwfNJU4+ndvO5DAY7cfpKBVqQz7QiCB4IPY57Ri2iQ=";

Hmm I got a different hash attempting to build this. `sha256-ikoxUvpLMngDOlHawq7i69mOcPGkV8q1capDU83QMWs=`
