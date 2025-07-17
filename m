From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Thu, 17 Jul 2025 19:16:49 +0000
Message-ID: <425607.rc2214103722@nixpkgs.nixlore.dev>
In-Reply-To: <425607.rc2213968758@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev> <425607.rc2213968758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#discussion_r2214103722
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

the `sources` is there similar to the way it's done in Cursor's package.nix, as they have 4 different downloads for combinations of x86_64/aarch64 and linux/darwin - need to confirm how Kiro is distributing their packages for other architectures and MacOS.
