From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuvio: init at 0.1.25-alpha
Date: Sun, 27 Sep 2026 14:30:36 +0000
Message-ID: <563138.rc4115708920@nixpkgs.nixlore.dev>
In-Reply-To: <563138.patch.6c250f6d7f39@nixpkgs.nixlore.dev>
References: <563138@nixpkgs.nixlore.dev> <563138.patch.6c250f6d7f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563138#discussion_r4115708920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuvio/package.nix b/pkgs/by-name/nu/nuvio/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +  # Upstream tests need a display server / Android emulator; nothing runnable headless.
> +  doCheck = false;
> +
> +  # Upstream's public client identifiers, shipped in every official release and
> +  # extracted from the official 0.1.25-alpha .deb (see SupabaseConfig, TmdbConfig
> +  # and TraktConfig in its composeApp-desktop jar). Client-side values by design;
> +  # baked in so sign-in and TMDB metadata work like official builds.

```suggestion
  # Upstream's public client identifiers,extracted from the official 0.1.25-alpha .deb ```
