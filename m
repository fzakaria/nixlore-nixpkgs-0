From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.{langchain,langgraph,langsmith}*: update
Date: Fri, 12 Dec 2025 23:27:30 +0000
Message-ID: <469718.rc2615838109@nixpkgs.nixlore.dev>
In-Reply-To: <469718.patch.5ab57534a5b6@nixpkgs.nixlore.dev>
References: <469718@nixpkgs.nixlore.dev> <469718.patch.5ab57534a5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469718#discussion_r2615838109
X-GitHub-Login: GaetanLepage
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

```suggestion
    inherit pname src version;
```
nit
