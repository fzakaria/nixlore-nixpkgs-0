From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nitrolaunch: init at 0.28.0
Date: Sat, 03 Jan 2026 22:54:37 +0000
Message-ID: <476478.rc2659196665@nixpkgs.nixlore.dev>
In-Reply-To: <476478.patch.7bfb1e861b69@nixpkgs.nixlore.dev>
References: <476478@nixpkgs.nixlore.dev> <476478.patch.7bfb1e861b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476478#discussion_r2659196665
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitrolaunch-gui-unwrapped/package.nix b/pkgs/by-name/ni/nitrolaunch-gui-unwrapped/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "nitrolaunch-gui";
> +  version = "0.28.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Nitrolaunch";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "nitrolaunch-gui";
```
- #277994
