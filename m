From: "debling" <debling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jol-cli: init at 0.17
Date: Mon, 04 Aug 2025 00:23:12 +0000
Message-ID: <430726.rc2250202129@nixpkgs.nixlore.dev>
In-Reply-To: <430726.rc2250136293@nixpkgs.nixlore.dev>
References: <430726@nixpkgs.nixlore.dev> <430726.rc2250136293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430726#discussion_r2250202129
X-GitHub-Login: debling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jol-cli/package.nix b/pkgs/by-name/jo/jol-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "0.17";
> +
> +  # The `-full` is the uberjar, containing all dependencies
> +  jarName = "jol-cli-${finalAttrs.version}-full.jar";
> +
> +  src = fetchurl {
> +    url = "mirror://maven/org/openjdk/jol/jol-cli/${finalAttrs.version}/${finalAttrs.jarName}";
> +    sha256 = "6ozzG33GwYgQynrq3L56KzUvslAmG4BgzlE+ipnrzRI=";

changed to hash and added the prefix to the hash str.
