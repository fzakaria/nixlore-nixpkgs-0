From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rustrland: init at 0.3.2
Date: Thu, 14 Aug 2025 01:19:02 +0000
Message-ID: <433510.rc2275010403@nixpkgs.nixlore.dev>
In-Reply-To: <433510.patch.3106d826f17d@nixpkgs.nixlore.dev>
References: <433510@nixpkgs.nixlore.dev> <433510.patch.3106d826f17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433510#discussion_r2275010403
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustrland/package.nix b/pkgs/by-name/ru/rustrland/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +pkgs.rustPlatform.buildRustPackage rec {
> +  pname = "rustrland";
> +  version = "0.3.2";
> +
> +  src = pkgs.fetchFromGitHub {
> +    owner = "mattdef";
> +    repo = "rustrland";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
