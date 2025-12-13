From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.{langchain,langgraph,langsmith}*: update
Date: Sat, 13 Dec 2025 04:32:03 +0000
Message-ID: <469718.rc2616060334@nixpkgs.nixlore.dev>
In-Reply-To: <469718.rc2615838109@nixpkgs.nixlore.dev>
References: <469718@nixpkgs.nixlore.dev> <469718.rc2615838109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469718#discussion_r2616060334
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uuid-utils/default.nix b/pkgs/development/python-modules/uuid-utils/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "aminalaee";
> +    repo = "uuid-utils";
> +    tag = version;
> +    hash = "sha256-oH+TA4UWet3ES247cQbl77hImcO5onfdn7uOIh2To4g=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit src;

Done
