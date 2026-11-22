From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbowarp-desktop: init at 1.17.1
Date: Sun, 22 Nov 2026 03:19:25 +0000
Message-ID: <590741.rc4656404199@nixpkgs.nixlore.dev>
In-Reply-To: <590741.patch.04b21318f97e@nixpkgs.nixlore.dev>
References: <590741@nixpkgs.nixlore.dev> <590741.patch.04b21318f97e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590741#discussion_r4656404199
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turbowarp-desktop/package.nix b/pkgs/by-name/tu/turbowarp-desktop/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +  meta = {
> +    description = "Scratch mod with a compiler to run projects faster";
> +    homepage = "https://desktop.turbowarp.org/";
> +    license = lib.licenses.gpl3Only;
> +    changelog = "https://github.com/TurboWarp/desktop/blob/v${finalAttrs.version}/changelog.md";
> +    mainProgram = "turbowarp-desktop";
> +    maintainers = with lib.maintainers; [ Yukkku ];
> +    platforms = lib.platforms.linux;

The builder should already handle this.
