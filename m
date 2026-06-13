From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-rules-dat: init at 202606122311
Date: Sat, 13 Jun 2026 17:28:28 +0000
Message-ID: <531413.rc3408322840@nixpkgs.nixlore.dev>
In-Reply-To: <531413.patch.235e50ae509c@nixpkgs.nixlore.dev>
References: <531413@nixpkgs.nixlore.dev> <531413.patch.235e50ae509c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531413#discussion_r3408322840
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v2/v2ray-rules-dat/package.nix b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  geositeDat = fetchurl {
> +    url = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/${version}/geosite.dat";
> +    hash = "sha256-/c/3OjfALveNnHS9NxonTeOiZyud6U/X4WHrGZSOs7Q=";
> +  };
> +in
> +stdenv.mkDerivation {

```suggestion
stdenvNoCC.mkDerivation {
```
