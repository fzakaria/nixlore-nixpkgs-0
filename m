From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herdr: init at 0.7.0
Date: Sun, 17 May 2026 15:49:04 +0000
Message-ID: <518310.rc3254910702@nixpkgs.nixlore.dev>
In-Reply-To: <518310.patch.fd20a35f1ad2@nixpkgs.nixlore.dev>
References: <518310@nixpkgs.nixlore.dev> <518310.patch.fd20a35f1ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518310#discussion_r3254910702
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  cargoHash = "sha256-xRAyn80t9YZRazcHqMfb3IrAQ1mLHpeV6Cc1+E2RVdE=";
> +
> +  zigDeps = zig_0_15.fetchDeps {
> +    inherit (finalAttrs) pname version;
> +    src = "${finalAttrs.src}/vendor/libghostty-vt";
> +    fetchAll = true;
> +    hash = "sha256-GTbHRmgVjq1J4mbiZvsQa78tUKSn9afFDH85d3rQQ3o=";
> +  };

`libghostty-vt` is already packaged in nixpkgs. Can we use that instead of vendoring?
