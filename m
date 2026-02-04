From: "samemrecebi" <samemrecebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Wed, 04 Feb 2026 10:41:12 +0000
Message-ID: <482846.rc2763345637@nixpkgs.nixlore.dev>
In-Reply-To: <482846.rc2751994136@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.rc2751994136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2763345637
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citron-emu/package.nix b/pkgs/by-name/ci/citron-emu/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +
> +  passthru = {
> +    withOptimsation = callPackage ./package.nix (args // { withOptitmization = true; });
> +  };
> +
> +  meta = {
> +    homepage = "https://citron-emu.org";
> +    changelog = "https://git.citron-emu.org/";

fixed
