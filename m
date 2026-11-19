From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brioche: 0.1.7 -> 0.1.8
Date: Thu, 19 Nov 2026 21:52:04 +0000
Message-ID: <590388.rc4635597434@nixpkgs.nixlore.dev>
In-Reply-To: <590388.rc4633853611@nixpkgs.nixlore.dev>
References: <590388@nixpkgs.nixlore.dev> <590388.rc4633853611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590388#discussion_r4635597434
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brioche/package.nix b/pkgs/by-name/br/brioche/package.nix
> @@ -63,7 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      description = "Package manager for building and running complex software projects";
>      homepage = "https://brioche.dev/";
>      downloadPage = "https://github.com/brioche-dev/brioche";
> -    changelog = "https://github.com/brioche-dev/brioche/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    changelog = "https://github.com/brioche-dev/brioche/blob/${finalAttrs.src.rev}/CHANGELOG.md";

I learned that `src.rev` was preferred in the changelogs of the form `https://github.com/OWNER/REPO/blob/${finalAttrs.src.rev}/CHANGELOG.md` as they work when users override `src` with `rev`. And it works when `tag` is set.
