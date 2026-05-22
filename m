From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiesel: init at 0.2.0
Date: Fri, 22 May 2026 22:05:26 +0000
Message-ID: <521655.rc3291411201@nixpkgs.nixlore.dev>
In-Reply-To: <521655.rc3291265186@nixpkgs.nixlore.dev>
References: <521655@nixpkgs.nixlore.dev> <521655.rc3291265186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521655#discussion_r3291411201
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiesel/package.nix b/pkgs/by-name/ki/kiesel/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  __structuredAttrs = true;
> +  passthru.tests.run = callPackage ./test.nix { kiesel = finalAttrs.finalPackage; };
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A JavaScript engine written in Zig";

Done.
