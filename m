From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semcode: init at 0.1.1
Date: Fri, 29 May 2026 20:42:47 +0000
Message-ID: <519458.rc3326823726@nixpkgs.nixlore.dev>
In-Reply-To: <519458.patch.d8d27afe4cb1@nixpkgs.nixlore.dev>
References: <519458@nixpkgs.nixlore.dev> <519458.patch.d8d27afe4cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519458#discussion_r3326823726
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/semcode/package.nix b/pkgs/by-name/se/semcode/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "semcode";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "facebookexperimental";
> +    repo = "semcode";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
