From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] aeroflare: init at 1.11.0
Date: Mon, 20 Jul 2026 15:51:20 +0000
Message-ID: <543567.rc3615608233@nixpkgs.nixlore.dev>
In-Reply-To: <543567.patch.aae71f663dbe@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev> <543567.patch.aae71f663dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567#discussion_r3615608233
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "cmd/aeroflare-ci"
> +  ];
> +  versionCheckProgramArg = "version";
> +
> +  meta = {
> +    description = "OCI-based Nix-Binary-Cache written in Go";
> +    homepage = "https://github.com/itzemoji/aeroflare";
> +    changelog = "https://github.com/itzemoji/aeroflare/blob/${finalAttrs.version}/CHANGELOG.md";

https://github.com/itzemoji/aeroflare/blob/1.11.0/CHANGELOG.md doesn't exist. You can specify a commit hash or a tag there.
```suggestion
    changelog = "https://github.com/itzemoji/aeroflare/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
