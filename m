From: "kallevmercury" <kallevmercury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterleaks: init at 1.1.1
Date: Wed, 18 Mar 2026 11:54:13 +0000
Message-ID: <500481.rc2952903257@nixpkgs.nixlore.dev>
In-Reply-To: <500481.patch.330d2496449f@nixpkgs.nixlore.dev>
References: <500481@nixpkgs.nixlore.dev> <500481.patch.330d2496449f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500481#discussion_r2952903257
X-GitHub-Login: kallevmercury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  installShellFiles,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "betterleaks";
> +  version = "1.1.0";

@kachick Thank you for creating this PR! Looks like I'll be able to close my duplicate, but I was wondering if we could bump to 1.1.1 to match the latest: https://github.com/betterleaks/betterleaks/releases/tag/v1.1.1?
