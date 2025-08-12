From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.9.4
Date: Tue, 12 Aug 2025 20:04:28 +0000
Message-ID: <429463.rc2271062829@nixpkgs.nixlore.dev>
In-Reply-To: <429463.rc2266807133@nixpkgs.nixlore.dev>
References: <429463@nixpkgs.nixlore.dev> <429463.rc2266807133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429463#discussion_r2271062829
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/${pname}
> +    cp -r target/* $out/share/${pname}
> +
> +    # GTK_THEME is not just set to adwaita, but to the *light* adwaita because otherwise the application is sort of unusable. the terminal still has unreadable text though (light on light).
> +    # Without _JAVA_AWT_WM_NONREPARENTING, if you launch filius, it's just a white window, i.e. broken.

it disagrees with this as there is no guideline for this in the *contributing* documentation and the linter is fine with this. it thinks doing this just leads to inconsistency between comments in terms of their line breaks. if you don't like scrolling horizontally, maybe enable line wrapping in your text editor?
