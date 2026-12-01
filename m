From: "fabiob" <fabiob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpaste: 45.5 -> 51.3
Date: Tue, 01 Dec 2026 01:37:15 +0000
Message-ID: <590232.rc4748028348@nixpkgs.nixlore.dev>
In-Reply-To: <590232.rc4745407702@nixpkgs.nixlore.dev>
References: <590232@nixpkgs.nixlore.dev> <590232.rc4745407702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590232#discussion_r4748028348
X-GitHub-Login: fabiob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpaste/package.nix b/pkgs/by-name/gp/gpaste/package.nix
> @@ -50,18 +53,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    gcr_4
>      libadwaita
>      pango
> +
> +    # The meson setup hook builds with -Dauto_features=enabled, so the optional
> +    # features (history encryption, the SQLite storage backend, remembering the
> +    # passphrase in the keyring and the password strength rating) need their
> +    # dependencies present.

Done, thanks!
