From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] raycast: 2.3.1.0 -> 2.4.1.0, update `meta.homepage`, add `meta.changelog`, add nyakase as maintainer
Date: Thu, 17 Sep 2026 17:52:50 +0000
Message-ID: <564294.rc4039887338@nixpkgs.nixlore.dev>
In-Reply-To: <564294.patch.71646b489900@nixpkgs.nixlore.dev>
References: <564294@nixpkgs.nixlore.dev> <564294.patch.71646b489900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564294#discussion_r4039887338
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
> @@ -67,7 +67,8 @@ stdenvNoCC.mkDerivation {
> [...]
>    meta = {
>      description = "Control your tools with a few keystrokes";
> -    homepage = "https://raycast.app/";
> +    homepage = "https://www.raycast.com";
> +    changelog = "https://www.raycast.com/changelog/macos/${lib.replaceString "." "-" (lib.versions.majorMinor finalAttrs.version)}";
>      license = lib.licenses.unfree;
>      mainProgram = "raycast";
>      maintainers = with lib.maintainers; [

if you want, feel free to add yourself to the maintainers entry ;)
