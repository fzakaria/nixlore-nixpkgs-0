From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-auth: init at 2.28.0
Date: Sun, 18 Jan 2026 19:20:12 +0000
Message-ID: <476518.rc2702658900@nixpkgs.nixlore.dev>
In-Reply-To: <476518.patch.6cda949dc25c@nixpkgs.nixlore.dev>
References: <476518@nixpkgs.nixlore.dev> <476518.patch.6cda949dc25c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476518#discussion_r2702658900
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-auth/default.nix b/pkgs/development/python-modules/supabase-auth/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "supabase";
> +    repo = "supabase-py";
> +    rev = "v${version}";
> +    hash = "sha256-8LppL3OTUsA7P7KssxlN/BFFqdxCK+fIhbiPxQTKNHc=";
> +  };
> +
> +  sourceRoot = "source/src/auth";


```suggestion
  sourceRoot = "${src.name}/src/auth";
```
