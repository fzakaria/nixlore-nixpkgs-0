From: "samemrecebi" <samemrecebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Wed, 04 Feb 2026 21:58:45 +0000
Message-ID: <482846.rc2766159366@nixpkgs.nixlore.dev>
In-Reply-To: <482846.rc2765091147@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.rc2765091147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2766159366
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citron-emu/package.nix b/pkgs/by-name/ci/citron-emu/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +
> +  passthru = {
> +    withOptimsation = callPackage ./package.nix (args // { withOptimisation = true; });
> +  };
> +
> +  meta = {
> +    homepage = "https://citron-emu.org";
> +    changelog = "https://git.citron-emu.org/Citron/Emulator/releases/tag/0.12.25";

Citroen dev team have an inconsistency with the version numbering, the new version they just released also now have a different one so I didn't feel it was a good idea to make it dependent on the version as the version and the tags might not match
