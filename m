From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] worm-hole: init at 4.1.1
Date: Sat, 06 Jun 2026 17:48:34 +0000
Message-ID: <528166.rc3367969371@nixpkgs.nixlore.dev>
In-Reply-To: <528166.patch.ae5cbb57df0c@nixpkgs.nixlore.dev>
References: <528166@nixpkgs.nixlore.dev> <528166.patch.ae5cbb57df0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528166#discussion_r3367969371
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worm-hole/package.nix b/pkgs/by-name/wo/worm-hole/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "worm-hole";
> +  version = "4.0.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "Rignchen";
> +    repo = "worm_hole";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
