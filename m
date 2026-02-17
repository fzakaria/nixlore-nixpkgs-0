From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Tue, 17 Feb 2026 18:35:49 +0000
Message-ID: <491344.rc2818502931@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc2818216613@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc2818216613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r2818502931
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,284 @@
> [...]
> +    meta = {
> +      description = "The elegant, powerful, and open-source mod manager from Nexus Mods";
> +      homepage = "https://www.nexusmods.com/about/vortex/";
> +      changelog = "https://github.com/Nexus-Mods/Vortex/releases/tag/v${finalAttrs.version}";
> +      license = lib.licenses.gpl3Only;
> +      maintainers = with lib.maintainers; [ caniko ];
> +      mainProgram = "vortex";
> +      platforms = ["x86_64-linux"];

Let's defer discussion until later in the PR. I'd prefer to optimistically declare `lib.platforms.linux` at least, and then do minimal testing via nixpkgs-review-gha.

`lib.platforms.windows` is an idealistic stretch goal, and probably something we're unlikely to actually maintain. That's definitely out-of-scope for the initial PR.
