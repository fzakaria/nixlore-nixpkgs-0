From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standard-clojure-style: init at 0.25.0
Date: Sat, 18 Oct 2025 05:31:19 +0000
Message-ID: <453021.rc2441586185@nixpkgs.nixlore.dev>
In-Reply-To: <453021.patch.90d3add6419e@nixpkgs.nixlore.dev>
References: <453021@nixpkgs.nixlore.dev> <453021.patch.90d3add6419e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453021#discussion_r2441586185
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/standard-clojure-style/package.nix b/pkgs/by-name/st/standard-clojure-style/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  nodejs,
> +}:
> +let
> +  pin = lib.importJSON ./pin.json;
> +  src = fetchFromGitHub {
> +    owner = "oakmac";
> +    repo = "standard-clojure-style-js";
> +    rev = "v${pin.version}";

```suggestion
    tag = "v${pin.version}";
```
