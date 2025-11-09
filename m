From: "ZenIsBestWolf" <ZenIsBestWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sun, 09 Nov 2025 18:04:14 +0000
Message-ID: <459868.rc2508226485@nixpkgs.nixlore.dev>
In-Reply-To: <459868.rc2507585230@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.rc2507585230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2508226485
X-GitHub-Login: ZenIsBestWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baballonia/package.nix b/pkgs/by-name/ba/baballonia/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  '';
> +
> +  meta = {
> +    mainProgram = "baballonia";
> +    platforms = lib.platforms.linux;
> +    homepage = "https://github.com/Project-Babble/Baballonia";
> +    description = "Free and open source eye and face tracking for social VR";
> +    license = {

I'm perfectly happy to add it to the license file, I just didn't think anything else utilized the Project Babble license.
