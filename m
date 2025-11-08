From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-arc-theme
Date: Sat, 08 Nov 2025 20:33:34 +0000
Message-ID: <459388.rc2507126334@nixpkgs.nixlore.dev>
In-Reply-To: <459388.patch.0a8ae0d55dd0@nixpkgs.nixlore.dev>
References: <459388@nixpkgs.nixlore.dev> <459388.patch.0a8ae0d55dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459388#discussion_r2507126334
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-arc-theme/package.nix b/pkgs/by-name/fc/fcitx5-arc-theme/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +        runHook postInstall
> +    '';
> +
> +    meta = with lib; {
> +        description = "Fcitx5 theme based on Arc theme";
> +        homepage = "https://github.com/Kienyew/fcitx5-arc-theme";
> +        license = licenses.mit;
> +        maintainers = with maintainers; [ Che-0129 ];

if you pay attention to the CI checks, you'd see the problem: `lib.maintainers.Che-0129` doesn't exist. you must add your entry in `maintainers/maintainer-list.nix`, and the commit should precede the newly added content (_please_, read the contributing docs)
