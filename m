From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Mon, 15 Sep 2025 06:49:27 +0000
Message-ID: <442841.rc2348028438@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.b28b29805be2@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.b28b29805be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2348028438
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thumbor-plugins-gifv/default.nix b/pkgs/development/python-modules/thumbor-plugins-gifv/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +let
> +  version = "0.1.5";
> +
> +  repo = fetchFromGitHub {
> +    owner = "thumbor";
> +    repo = "thumbor-plugins";
> +    rev = "thumbor-plugins-gifv-v${version}";

```suggestion
    tag = "thumbor-plugins-gifv-v${version}";
```
