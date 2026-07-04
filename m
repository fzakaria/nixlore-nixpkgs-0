From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bendsql: init at 0.34.2
Date: Sat, 04 Jul 2026 10:00:59 +0000
Message-ID: <537762.rc3522963763@nixpkgs.nixlore.dev>
In-Reply-To: <537762.patch.4e45f75b8e30@nixpkgs.nixlore.dev>
References: <537762@nixpkgs.nixlore.dev> <537762.patch.4e45f75b8e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537762#discussion_r3522963763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bendsql/package.nix b/pkgs/by-name/be/bendsql/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  meta = {
> +    description = "Native command-line client for Databend";
> +    mainProgram = "bendsql";
> +    homepage = "https://github.com/databendlabs/bendsql";
> +    changelog = "https://github.com/databendlabs/bendsql/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

This must be set. Please add your maintainer entry in this PR, not another one.
