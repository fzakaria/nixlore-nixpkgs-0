From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trailbase: init at 0.32.2
Date: Wed, 19 Aug 2026 12:43:40 +0000
Message-ID: <552737.rc3813031955@nixpkgs.nixlore.dev>
In-Reply-To: <552737.rc3805465782@nixpkgs.nixlore.dev>
References: <552737@nixpkgs.nixlore.dev> <552737.rc3805465782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552737#discussion_r3813031955
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) trailbase;
> +    };
> +    services.default = {
> +      imports = [ (lib.modules.importApply ./service.nix { }) ];
> +      trailbase.package = finalAttrs.finalPackage;

good call
