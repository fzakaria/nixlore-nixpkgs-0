From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-desktop: init at 26.07
Date: Tue, 28 Jul 2026 16:27:02 +0000
Message-ID: <543940.rc3667386053@nixpkgs.nixlore.dev>
In-Reply-To: <543940.rc3665415252@nixpkgs.nixlore.dev>
References: <543940@nixpkgs.nixlore.dev> <543940.rc3665415252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543940#discussion_r3667386053
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-desktop/package.nix b/pkgs/by-name/go/gomuks-desktop/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    description = "${gomuks-web.meta.description} (Electron frontend)";
> +    mainProgram = "gomuks-desktop";
> +    inherit (gomuks-web.meta) license;
> +    maintainers = with lib.maintainers; [
> +      logn
> +      xaltsc
> +    ];
> +    platforms = lib.platforms.linux;

There are some particular issues that have made Darwin support difficult. I plan on re-enabling it in the future.
