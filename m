From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxdraw: init at 0.2.0
Date: Sat, 31 Jan 2026 14:20:05 +0000
Message-ID: <483951.rc2749613093@nixpkgs.nixlore.dev>
In-Reply-To: <483951.rc2747866837@nixpkgs.nixlore.dev>
References: <483951@nixpkgs.nixlore.dev> <483951.rc2747866837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483951#discussion_r2749613093
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxdraw/package.nix b/pkgs/by-name/ox/oxdraw/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    env.OXDRAW_BUNDLED_WEB_DIST = frontend;
> +
> +    passthru.updateScript = nix-update-script { };
> +
> +    meta = {
> +      description = "Diagram as Code Tool Written in Rust with Draggable Editing";
> +      homepage = "https://github.com/RohanAdwankar/oxdraw";
> +      changelog = "https://github.com/RohanAdwankar/oxdraw/releases/tag/${finalAttrs.version}";

Oh, oops ^^'
Good catch!
