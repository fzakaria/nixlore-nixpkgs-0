From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.13.0 -> 3.0.1
Date: Sat, 21 Nov 2026 18:44:20 +0000
Message-ID: <590890.rc4654357213@nixpkgs.nixlore.dev>
In-Reply-To: <590890.r6007271585@nixpkgs.nixlore.dev>
References: <590890@nixpkgs.nixlore.dev> <590890.r6007271585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590890#discussion_r4654357213
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -16,7 +16,25 @@
> [...]
> +
> +  The module creates the library folder and grants Aurral access to it.
> +  `LIBRARY_FOLDER` replaces the deprecated `DOWNLOAD_FOLDER`.
> +  The module still supports `DOWNLOAD_FOLDER`.
> +  Complete database migrations on Aurral 2.x before upgrading.
> +  Back up {option}`services.aurral.dataDir` before upgrading.
> +  Keep the existing data directory.
> +  The NixOS service does not require `/config`.

I don't know what it refers to, or why users of NixOS should care. (I think it's some upstream docker image reference?)
