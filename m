From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sun, 23 Aug 2026 01:28:54 +0000
Message-ID: <548099.rc3837444586@nixpkgs.nixlore.dev>
In-Reply-To: <548099.patch.e51deffaafab@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev> <548099.patch.e51deffaafab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#discussion_r3837444586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +  libayatana-appindicator,
> +  wrapGAppsHook3,
> +  runtime ? "cef",
> +}:
> +
> +assert lib.assertOneOf "runtime" runtime [
> +  "cef"
> +  "wry"

Is the added complexity really worth it for just wayland and lost functionality? IMO we should remove it.
