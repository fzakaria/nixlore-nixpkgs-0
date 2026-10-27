From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixedit: init at 0.1.0
Date: Tue, 27 Oct 2026 20:19:29 +0000
Message-ID: <501736.rc4393679429@nixpkgs.nixlore.dev>
In-Reply-To: <501736.patch.fc561f5ef8dc@nixpkgs.nixlore.dev>
References: <501736@nixpkgs.nixlore.dev> <501736.patch.fc561f5ef8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501736#discussion_r4393679429
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "nixedit";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "roamingparrot";
> +    repo = "nixos-config-manager";

https://github.com/roamingparrot/nixos-config-manager

return 404.
