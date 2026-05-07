From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Thu, 07 May 2026 23:27:27 +0000
Message-ID: <516038.rc3205248006@nixpkgs.nixlore.dev>
In-Reply-To: <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r3205248006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrom/package.nix b/pkgs/by-name/re/retrom/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    homepage = "https://github.com/JMBeresford/retrom";
> +    changelog = "https://github.com/JMBeresford/retrom/releases/tag/v${finalAttrs.version}";
> +    license = licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +      concurac
> +    ];
> +    # Upstream supports macOS and Windows but only Linux is tested in nixpkgs
> +    platforms = platforms.linux;

```suggestion
  meta = {
    description = "Desktop client for the Retrom game library management service";
    homepage = "https://github.com/JMBeresford/retrom";
    changelog = "https://github.com/JMBeresford/retrom/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [
      concurac
    ];
    # Upstream supports macOS and Windows but only Linux has so far been tested
    platforms = platforms.linux;
```
