From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigscient: init at 0.17.0
Date: Sun, 04 Oct 2026 22:05:08 +0000
Message-ID: <570091.rc4179518437@nixpkgs.nixlore.dev>
In-Reply-To: <570091.patch.9a40d3076ea6@nixpkgs.nixlore.dev>
References: <570091@nixpkgs.nixlore.dev> <570091.patch.9a40d3076ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570091#discussion_r4179518437
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zigscient/package.nix b/pkgs/by-name/zi/zigscient/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  deps = callPackage ./deps_0_17.nix { };
> +  nativeBuildInputs = [ zig_0_17 ];
> +
> +  src = fetchFromGitHub {
> +    owner = "llogick";
> +    repo = "zigscient";
> +    rev = "c62e83f67dfbe97b1fb1d5b5a06ec4af9bf0ad90";

any reason not to use the tag?
```suggestion
    tag = finalAttrs.version;
```
