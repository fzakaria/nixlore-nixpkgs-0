From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Fri, 18 Jul 2025 19:34:46 +0000
Message-ID: <425607.rc2216803178@nixpkgs.nixlore.dev>
In-Reply-To: <425607.rc2213968758@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev> <425607.rc2213968758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#discussion_r2216803178
X-GitHub-Login: Vuks69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  fetchurl,
> +  extraCommandLineArgs ? "",
> +  useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,
> +}:
> +
> +let
> +  build = "202507140012";
> +  sources = {

In the name of KISS/not reinventing the wheel I'd rather keep it the way it is, similar to how Cursor does it, unless there's serious benefits to it.
