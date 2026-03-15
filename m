From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alcarin-tengwar: init at 0.83
Date: Sun, 15 Mar 2026 23:26:16 +0000
Message-ID: <500240.rc2937524318@nixpkgs.nixlore.dev>
In-Reply-To: <500240.patch.7082a72f59ba@nixpkgs.nixlore.dev>
References: <500240@nixpkgs.nixlore.dev> <500240.patch.7082a72f59ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500240#discussion_r2937524318
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alcarin-tengwar/package.nix b/pkgs/by-name/al/alcarin-tengwar/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "alcarin-tengwar";
> +  version = "0.83";
> +
> +  src = fetchzip {
> +    url = "https://github.com/Tosche/Alcarin-Tengwar/archive/${rev}.zip";
> +    hash = "sha256-W1PJ2ABjtGUhWp6XBUq6Zox7uG81tMEs13GidfwgD6Q=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "Tosche";
    repo = "Alcarin-Tengwar";
    rev = "a4530d430ea01871b0b0a54d1de218d2ffde0ea5";
    hash = "...";
  };
```
