From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.xiaomi-vacuum-map-card: init at 2.3.1
Date: Wed, 23 Jul 2025 19:34:54 +0000
Message-ID: <427291.rc2226469659@nixpkgs.nixlore.dev>
In-Reply-To: <427291.patch.df42bfe4862c@nixpkgs.nixlore.dev>
References: <427291@nixpkgs.nixlore.dev> <427291.patch.df42bfe4862c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427291#discussion_r2226469659
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/xiaomi-vacuum-map-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/xiaomi-vacuum-map-card/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "xiaomi-vacuum-map-card";
> +  version = "2.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "PiotrMachowski";
> +    repo = "lovelace-xiaomi-vacuum-map-card";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
