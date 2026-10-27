From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Tue, 27 Oct 2026 09:35:00 +0000
Message-ID: <571418.rc4387095099@nixpkgs.nixlore.dev>
In-Reply-To: <571418.rc4387073196@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.rc4387073196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4387095099
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Open-source, native image editor with layered PSD/PSB support";
> +    homepage = "https://github.com/storytold/photocraft";
> +    changelog = "https://github.com/storytold/photocraft/releases/tag/v${finalAttrs.version}";

Fixed !
