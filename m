From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-assistant-desktop: init at 0.3.6
Date: Fri, 15 May 2026 21:17:24 +0000
Message-ID: <514870.rc3251052616@nixpkgs.nixlore.dev>
In-Reply-To: <514870@nixpkgs.nixlore.dev>
References: <514870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514870#discussion_r3251052616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant-companion/package.nix b/pkgs/by-name/mu/music-assistant-companion/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  libappindicator-gtk3,
> +  pulseaudio,
> +  rubyPackages,
> +  webkitgtk_4_1,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "music-assistant-companion";

```suggestion
  pname = "music-assistant-desktop";
```
They are not very consistent with the naming upstream. Usually they call it Music Assistant Desktop Companion and intuitively I would have called it music-assistant-desktop when I just wanted to package it, too.
