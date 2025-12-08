From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.ingress: init at 1.2.9
Date: Mon, 08 Dec 2025 12:47:52 +0000
Message-ID: <468963.rc2598504821@nixpkgs.nixlore.dev>
In-Reply-To: <468963.patch.446fac0159ab@nixpkgs.nixlore.dev>
References: <468963@nixpkgs.nixlore.dev> <468963.patch.446fac0159ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468963#discussion_r2598504821
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/ingress/package.nix b/pkgs/servers/home-assistant/custom-components/ingress/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  owner = "lovelylain";
> +  domain = "ingress";
> +  version = "1.2.9";
> +
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = "hass_ingress";
> +    rev = version;

```suggestion
    tag = version;
```
