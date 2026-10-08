From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Thu, 08 Oct 2026 03:38:48 +0000
Message-ID: <549682.rc4214329464@nixpkgs.nixlore.dev>
In-Reply-To: <549682.rc4121770358@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.rc4121770358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4214329464
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    strictDeps = true;
> +    __structuredAttrs = true;
> +
> +    pnpmDeps = fetchPnpmDeps {
> +      inherit (finalAttrs) pname version src;
> +      inherit pnpm;
> +      fetcherVersion = 4;
> +      hash = "sha256-S/Q4+kSOIrL7JSebH0XWGCCMaegre9Fx63RbuIs5P9s=";

i've updated to 3.5.0, hopefully this isn't an issue going forward
