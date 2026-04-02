From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] constrict: 25.12.1 -> 26.2
Date: Thu, 02 Apr 2026 17:43:38 +0000
Message-ID: <505053.rc3029436167@nixpkgs.nixlore.dev>
In-Reply-To: <505053.patch.1bbe0630952b@nixpkgs.nixlore.dev>
References: <505053@nixpkgs.nixlore.dev> <505053.patch.1bbe0630952b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505053#discussion_r3029436167
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/constrict/package.nix b/pkgs/by-name/co/constrict/package.nix
> @@ -1,33 +1,35 @@
> [...]
> -  gst-thumbnailers,
> -  glycin-loaders,
> +  meson,
> +  ninja,
> +  nix-update-script,
> +  pkg-config,
> +  python3Packages,
> +  wrapGAppsHook4,

Could you avoid this diff hunk and only leave the `fetchFromGit{Hub - > Lab}` diff line? I think there's sense in putting first nativeBuildInputs' arguments, and the previous order was fine. If you wish to change the order of arguments according to another principle, do that in a separate commit.
