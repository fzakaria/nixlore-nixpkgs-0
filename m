From: "kiriwalawren" <kiriwalawren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainerr: init at 3.31.0
Date: Fri, 23 Oct 2026 21:05:46 +0000
Message-ID: <577983.rc4364225676@nixpkgs.nixlore.dev>
In-Reply-To: <577983.rc4364143289@nixpkgs.nixlore.dev>
References: <577983@nixpkgs.nixlore.dev> <577983.rc4364143289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577983#discussion_r4364225676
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

I have not personally tested on darwin. I do not own a Mac. But it does seem to build on darwin: https://github.com/NixOS/nixpkgs/actions/runs/40008957577/job/120604196628?pr=577983

What would be the process for verifying if it works on darwin if the author does not own a Mac?
