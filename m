From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: init at 0.0.156
Date: Fri, 26 Sep 2025 09:51:06 +0000
Message-ID: <446292.rc2381715287@nixpkgs.nixlore.dev>
In-Reply-To: <446292.patch.697e7ab15444@nixpkgs.nixlore.dev>
References: <446292@nixpkgs.nixlore.dev> <446292.patch.697e7ab15444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446292#discussion_r2381715287
X-GitHub-Login: faukah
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

Nit:

I think this is not quite ideal, the project has `modern Markdown linter and formatter, built for speed with Rust` as well as `A Markdown Linter written in Rust` among its descriptions.
I guess the `in Rust` part does not get included here, but `Modern Markdown linter and formatter, built for speed` or somehting along the likes might be a bit better.

`Markdown Linter` is not very descriptive.
