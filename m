From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emissary: init at 0.3.0
Date: Mon, 19 Jan 2026 20:44:23 +0000
Message-ID: <479114.rc2706032920@nixpkgs.nixlore.dev>
In-Reply-To: <479114.patch.acf5bf6b34d8@nixpkgs.nixlore.dev>
References: <479114@nixpkgs.nixlore.dev> <479114.patch.acf5bf6b34d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479114#discussion_r2706032920
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "emissary";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "altonen";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "emissary";
```
(not required) It seems to be more preferred to hard-code values like this instead of using the `pname`.

Additionally, the PR title should just be `emissary: init at 0.3.0` :)
