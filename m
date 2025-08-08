From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bork: init at 0.4.0-unstable-2025-04-18
Date: Fri, 08 Aug 2025 03:58:59 +0000
Message-ID: <431913.rc2261880189@nixpkgs.nixlore.dev>
In-Reply-To: <431913.patch.8edab4fd19cc@nixpkgs.nixlore.dev>
References: <431913@nixpkgs.nixlore.dev> <431913.patch.8edab4fd19cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431913#discussion_r2261880189
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bork/package.nix b/pkgs/by-name/bo/bork/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +let
> +  zig = zig_0_14;
> +in
> +stdenv.mkDerivation rec {
> +  name = "bork";
> +  version = "0.4.0.1";

where did you get this version from?

since you're using the current latest commit, consider:
```suggestion
  version = "0.4.0-unstable-2025-04-18";
```
