From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuvio: init at 0.1.25-alpha
Date: Sun, 27 Sep 2026 14:30:15 +0000
Message-ID: <563138.rc4115707911@nixpkgs.nixlore.dev>
In-Reply-To: <563138.patch.6c250f6d7f39@nixpkgs.nixlore.dev>
References: <563138@nixpkgs.nixlore.dev> <563138.patch.6c250f6d7f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563138#discussion_r4115707911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuvio/package.nix b/pkgs/by-name/nu/nuvio/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +    TMDB_API_KEY=01926d2187b6a5d861eefc750e9df3e3
> +    TRAKT_CLIENT_ID=5783db7c46a5b22f072d4b224f9bd7dc2cbaba66dbe3515d1feb59e3ca72394c
> +    TRAKT_CLIENT_SECRET=bf6e7561dafee902f5a2a67d2b31feac1563632f331f3958c978aff6389ea384
> +    EOF
> +  '';
> +
> +  # Gradle build, but the cmake binary is needed for the player's build.sh:
> +  # keep the cmake hook out of configurePhase.

```suggestion
```
