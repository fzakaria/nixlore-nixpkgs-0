From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: init at 0.0.156
Date: Thu, 09 Oct 2025 06:57:20 +0000
Message-ID: <446292.rc2415750178@nixpkgs.nixlore.dev>
In-Reply-To: <446292.rc2381715287@nixpkgs.nixlore.dev>
References: <446292@nixpkgs.nixlore.dev> <446292.rc2381715287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446292#discussion_r2415750178
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  versionCheckProgramArg = "--version";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Markdown Linter";

I've changed it to `"Markdown linter and formatter"` and added `meta.longDescription`.

ref: https://github.com/NixOS/nixpkgs/compare/a696608e12910c8c692f0b19a7e3915bb4e5c21e..3385a9659a0102280483d525fb10d9cecfc67d59
