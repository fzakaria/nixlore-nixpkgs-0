From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainerr: init at 3.31.0
Date: Fri, 23 Oct 2026 20:54:07 +0000
Message-ID: <577983.rc4364143289@nixpkgs.nixlore.dev>
In-Reply-To: <577983.patch.7bee82553d44@nixpkgs.nixlore.dev>
References: <577983@nixpkgs.nixlore.dev> <577983.patch.7bee82553d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577983#discussion_r4364143289
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maintainerr/package.nix b/pkgs/by-name/ma/maintainerr/package.nix
> @@ -0,0 +1,180 @@
> [...]
> +  meta = {
> +    description = "Rules-based media library maintenance tool for Plex/Jellyfin";
> +    homepage = "https://github.com/Maintainerr/Maintainerr";
> +    changelog = "https://github.com/Maintainerr/Maintainerr/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ kiriwalawren ];
> +    mainProgram = "maintainerr";
> +    platforms = lib.platforms.linux;

Did you test it on darwin?
