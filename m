From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gershwin-system: init at 0-unstable-2026-08-19
Date: Mon, 24 Aug 2026 22:25:57 +0000
Message-ID: <556229.rc3847973267@nixpkgs.nixlore.dev>
In-Reply-To: <556229.rc3847930242@nixpkgs.nixlore.dev>
References: <556229@nixpkgs.nixlore.dev> <556229.rc3847930242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556229#discussion_r3847973267
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gershwin-system/package.nix b/pkgs/by-name/ge/gershwin-system/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    export DESTDIR=$out
> +    make
> +    runHook postBuildPhase
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/gershwin-desktop/gershwin-system";
> +    description = "This project contains files that get populated in /System that are not part of other Gerswhin repositories.";

Ok, I've updated it to be a little more succinct and specific to what the project is. Let me know what you think:

"Gershwin Desktop configuration defaults and scaffolding files."

For future reference, where can I find the guidelines for package descriptions?
