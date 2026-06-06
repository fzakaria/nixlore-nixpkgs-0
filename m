From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-lovelace-modules.trash-card: init at 2.4.7
Date: Sat, 06 Jun 2026 22:40:15 +0000
Message-ID: <525127.rc3368387615@nixpkgs.nixlore.dev>
In-Reply-To: <525127.patch.3f1fb205c274@nixpkgs.nixlore.dev>
References: <525127@nixpkgs.nixlore.dev> <525127.patch.3f1fb205c274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525127#discussion_r3368387615
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/trash-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/trash-card/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  passthru.entrypoint = "trashcard.js";
> +
> +  meta = {
> +    description = "Custom Home Assistant card that displays your current and upcoming trash collection schedule.";
> +    homepage = "https://github.com/idaho/hassio-trash-card";
> +    changelog = "https://github.com/idaho/hassio-trash-card/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/idaho/hassio-trash-card/releases/tag/${finalAttrs.src.tag}";
```
