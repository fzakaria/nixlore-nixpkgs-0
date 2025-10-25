From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.sws12500: init at 1.6.6
Date: Sat, 25 Oct 2025 01:34:33 +0000
Message-ID: <454998.rc2462335017@nixpkgs.nixlore.dev>
In-Reply-To: <454998.patch.c7b369c0084b@nixpkgs.nixlore.dev>
References: <454998@nixpkgs.nixlore.dev> <454998.patch.c7b369c0084b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454998#discussion_r2462335017
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/sws12500/package.nix b/pkgs/servers/home-assistant/custom-components/sws12500/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-AH2ljZcsCXBZmmJc+97U03X2jqJlWQQTl9fmcGBtyrA=";
> +  };
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/schizza/sws-12500-custom-component/releases/tag${version}";
> +    description = "Integrates your Sencor SWS 12500 or 16600, GARNI, BRESSER weather stations seamlessly into Home Assistant";
> +    homepage = "https://github.com/schizza/sws-12500-custom-component";
> +    maintainers = with maintainers; [ larsianer ];

```suggestion
    maintainers = with lib.maintainers; [ larsianer ];
```
