From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Wed, 09 Sep 2026 06:09:37 +0000
Message-ID: <548099.rc3965180062@nixpkgs.nixlore.dev>
In-Reply-To: <548099.patch.e51deffaafab@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev> <548099.patch.e51deffaafab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#discussion_r3965180062
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +    pnpmConfigHook
> +    wrapGAppsHook3
> +  ];
> +
> +  buildInputs = [
> +    gtk3
> +    libayatana-appindicator
> +    # always needed at least until https://github.com/tauri-apps/tauri/pull/15068 gets merged

This got merged, albeit as https://github.com/tauri-apps/tauri/pull/15985 instead of the PR mentioned here (as the PR mentioned here got closed).
