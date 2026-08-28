From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycast: init at 0.10.3-beta.72
Date: Fri, 28 Aug 2026 18:08:17 +0000
Message-ID: <557439.rc3882916885@nixpkgs.nixlore.dev>
In-Reply-To: <557439.rc3882100264@nixpkgs.nixlore.dev>
References: <557439@nixpkgs.nixlore.dev> <557439.rc3882100264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557439#discussion_r3882916885
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinycast/package.nix b/pkgs/by-name/ti/tinycast/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pname = "tinycast";
> +  inherit (sources) version;
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/abue-ammar/tinycast/releases/download/${sources.tag}/Tinycast-${sources.version}.dmg";

I don't see any reason not to if you can.
