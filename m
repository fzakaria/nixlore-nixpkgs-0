From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: init at 0.0.156
Date: Fri, 26 Sep 2025 10:04:32 +0000
Message-ID: <446292.rc2381776486@nixpkgs.nixlore.dev>
In-Reply-To: <446292.rc2381715287@nixpkgs.nixlore.dev>
References: <446292@nixpkgs.nixlore.dev> <446292.rc2381715287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446292#discussion_r2381776486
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

https://github.com/NixOS/nixpkgs/blob/1d6959188709e73344b8fb63e68fe64a13d24b0d/pkgs/README.md?plain=1#L492-L500

I'm unsure if these words fit the `avoid subjective language` rule.	

- Modern
- built for speed
