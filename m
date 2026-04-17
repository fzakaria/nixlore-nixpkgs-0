From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-oxide: init at 0.3.32
Date: Fri, 17 Apr 2026 22:00:59 +0000
Message-ID: <510942.rc3103524677@nixpkgs.nixlore.dev>
In-Reply-To: <510942.rc3103251584@nixpkgs.nixlore.dev>
References: <510942@nixpkgs.nixlore.dev> <510942.rc3103251584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510942#discussion_r3103524677
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf-oxide/package.nix b/pkgs/by-name/pd/pdf-oxide/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Fastest PDF library for text extraction, image extraction, and markdown conversion";
> +    homepage = "https://github.com/yfedoseev/pdf_oxide";
> +    changelog = "https://github.com/yfedoseev/pdf_oxide/releases/tag/v${finalAttrs.version}";

Thanks I have updated it
