From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlclient: 4.18.0-3768 -> 4.19.0-4005
Date: Sat, 06 Sep 2025 17:40:00 +0000
Message-ID: <440575.rc2328021655@nixpkgs.nixlore.dev>
In-Reply-To: <440575.patch.1a4943a67fab@nixpkgs.nixlore.dev>
References: <440575@nixpkgs.nixlore.dev> <440575.patch.1a4943a67fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440575#discussion_r2328021655
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlclient/package.nix b/pkgs/by-name/tl/tlclient/package.nix
> @@ -9,71 +9,64 @@
> [...]
> -      maintainers = with lib.maintainers; [ felixalbrigtsen ];
> -      platforms = with lib.platforms; linux ++ darwin ++ windows;
> -      broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
> -      mainProgram = "tlclient";
> +  meta = {
> +    description = "Linux remote desktop client built on open source technology";
> +    license = {
> +      fullName = "Cendio End User License Agreement 3.2";

The license at https://www.cendio.com/thinlinc/docs/legal/eula/ is no longer versioned, and this should probably be changed to "Cendio end-user license agreement". [Old version, archived](https://web.archive.org/web/20250211212712/https://www.cendio.com/thinlinc/docs/legal/eula/)
