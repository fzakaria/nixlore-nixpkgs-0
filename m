From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caelestia-shell, caelestia-cli: init at 2.3.0
Date: Fri, 14 Aug 2026 12:07:39 +0000
Message-ID: <552624.rc3783492507@nixpkgs.nixlore.dev>
In-Reply-To: <552624.patch.3ae3aa0d37d0@nixpkgs.nixlore.dev>
References: <552624@nixpkgs.nixlore.dev> <552624.patch.3ae3aa0d37d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552624#discussion_r3783492507
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caelestia-cli/package.nix b/pkgs/by-name/ca/caelestia-cli/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  dconf,
> +  killall,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "caelestia-cli";
> +  __structuredAttrs = true;
> +  version = "751fbc555a83faba5dd589270d14eeb22afab174";

Please use a released revision if possible: https://github.com/caelestia-dots/cli/releases/tag/v1.1.2
