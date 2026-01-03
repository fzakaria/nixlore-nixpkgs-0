From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brotato: init at 1.1.13.2
Date: Sat, 03 Jan 2026 01:11:17 +0000
Message-ID: <476437.rc2658622879@nixpkgs.nixlore.dev>
In-Reply-To: <476437.patch.d9c72cf941a7@nixpkgs.nixlore.dev>
References: <476437@nixpkgs.nixlore.dev> <476437.patch.d9c72cf941a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476437#discussion_r2658622879
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brotato/package.nix b/pkgs/by-name/br/brotato/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  srcIcon = fetchurl {
> +    name = "brotato.icns";
> +    url = "https://shared.fastly.steamstatic.com/community_assets/images/apps/1942280/c096e6b30bcb9749183fe5d1b78f77de7ae89383.icns";
> +    hash = "sha256-6ZZ1kqdOjqwIByrX1Bqrhy2yMaShlsbsEhuDBTK77gw=";
> +  };
> +
> +  unpackPhase = ":";

```suggestion
  dontUnpack = true;
```
