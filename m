From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Mon, 16 Feb 2026 19:02:54 +0000
Message-ID: <491086.rc2813727895@nixpkgs.nixlore.dev>
In-Reply-To: <491086.patch.888f99c271da@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.patch.888f99c271da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2813727895
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pana/package.nix b/pkgs/by-name/pa/pana/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "pana";
> +  version = "0.23.9";
> +
> +  # Fetch the whole monorepo
> +  src = fetchFromGitHub {
> +    owner = "dart-lang";
> +    repo = "pana";
> +    rev = version;

```suggestion
    tag = version;
```
