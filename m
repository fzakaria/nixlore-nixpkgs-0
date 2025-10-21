From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] live-server: 0.10.1 -> 0.11.0
Date: Tue, 21 Oct 2025 17:29:27 +0000
Message-ID: <454218.rc2449145585@nixpkgs.nixlore.dev>
In-Reply-To: <454218.patch.6bb34eb6e1e0@nixpkgs.nixlore.dev>
References: <454218@nixpkgs.nixlore.dev> <454218.patch.6bb34eb6e1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454218#discussion_r2449145585
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/live-server/package.nix b/pkgs/by-name/li/live-server/package.nix
> @@ -30,10 +30,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      description = "Local network server with live reload feature for static pages";
>      downloadPage = "https://github.com/lomirus/live-server/releases";
>      homepage = "https://github.com/lomirus/live-server";
> -    changelog = "https://github.com/lomirus/live-server/releases/tag/v${finalAttrs.version}";
> +    changelog = "https://github.com/lomirus/live-server/releases/tag/${finalAttrs.src.tag}";

I don't like this but it's fine
