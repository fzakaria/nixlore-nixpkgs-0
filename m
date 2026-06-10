From: "KiKoS0" <KiKoS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inngest: init at 1.34.0
Date: Wed, 10 Jun 2026 13:52:21 +0000
Message-ID: <513849.rc3388864043@nixpkgs.nixlore.dev>
In-Reply-To: <513849.rc3384815019@nixpkgs.nixlore.dev>
References: <513849@nixpkgs.nixlore.dev> <513849.rc3384815019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513849#discussion_r3388864043
X-GitHub-Login: KiKoS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +        pnpm = pnpm_10;
> +        sourceRoot = "${finalAttrs.src.name}/ui";
> +        fetcherVersion = 3;
> +        hash = "sha256-yVaALhvn3b8qzKp9xx9ba7w6CzpPU72TtZo3QX8coVU=";
> +      }).overrideAttrs
> +        (old: {
> +          env = (old.env or { }) // {
> +            npm_config_manage_package_manager_versions = "false";

not really i believe i added it when I used pnpm instead of pnpm_10
