From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratspeak: init at 1.0.25
Date: Fri, 14 Aug 2026 15:02:38 +0000
Message-ID: <547494.rc3784877665@nixpkgs.nixlore.dev>
In-Reply-To: <547494.patch.7490ec4ea4e2@nixpkgs.nixlore.dev>
References: <547494@nixpkgs.nixlore.dev> <547494.patch.7490ec4ea4e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547494#discussion_r3784877665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "Reticulum and LXMF client with messaging, file sharing, voice calls and LoRa support";
> +    homepage = "https://github.com/ratspeak/Ratspeak";
> +    changelog = "https://github.com/ratspeak/Ratspeak/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/ratspeak/Ratspeak/releases/tag/${finalAttrs.src.tag}";
```
