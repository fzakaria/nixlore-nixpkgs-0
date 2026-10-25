From: "kiriwalawren" <kiriwalawren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainerr: init at 3.31.0
Date: Sun, 25 Oct 2026 21:07:54 +0000
Message-ID: <577983.rc4372425919@nixpkgs.nixlore.dev>
In-Reply-To: <577983.rc4364143289@nixpkgs.nixlore.dev>
References: <577983@nixpkgs.nixlore.dev> <577983.rc4364143289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577983#discussion_r4372425919
X-GitHub-Login: kiriwalawren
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

> That action builds the CI's dev shell not the package. Setting meta.platforms = lib.platforms.linux; also tells CI to only build it on linux.

Thanks for letting me know. I was not aware of that. The PR template does not make that clear.
