From: "jecaro" <jecaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podcast-dl: init at 12.1.8
Date: Sun, 09 Aug 2026 11:51:51 +0000
Message-ID: <550725.rc3743684749@nixpkgs.nixlore.dev>
In-Reply-To: <550725.rc3743624824@nixpkgs.nixlore.dev>
References: <550725@nixpkgs.nixlore.dev> <550725.rc3743624824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550725#discussion_r3743684749
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809115151.kj41m7KBnq-7pKRO2PfBs9dOw7ra8f7fgiP7r2KvgzQ@z>

> diff --git a/pkgs/by-name/po/podcast-dl/package.nix b/pkgs/by-name/po/podcast-dl/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A CLI for downloading podcasts";
> +    homepage = "https://github.com/lightpohl/podcast-dl";
> +    changelog = "https://github.com/lightpohl/podcast-dl/releases/tag/v${finalAttrs.version}";

Done. Thanks.
