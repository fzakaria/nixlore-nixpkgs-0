From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flying-carpet: init at 9.0.0
Date: Mon, 20 Oct 2025 14:02:30 +0000
Message-ID: <451842.rc2445119190@nixpkgs.nixlore.dev>
In-Reply-To: <451842.patch.74098b69f3c8@nixpkgs.nixlore.dev>
References: <451842@nixpkgs.nixlore.dev> <451842.patch.74098b69f3c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451842#discussion_r2445119190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flying-carpet/package.nix b/pkgs/by-name/fl/flying-carpet/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  buildInputs =
> +    lib.optionals stdenv.hostPlatform.isLinux [
> +      glib-networking
> +      openssl
> +      webkitgtk_4_1
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      dbus # libdbus-sys

dbus on darwin? You are sure about that?
