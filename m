From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disktest: init at 2.1.0
Date: Sun, 04 Jan 2026 16:52:02 +0000
Message-ID: <476870.rc2659791827@nixpkgs.nixlore.dev>
In-Reply-To: <476870.patch.11f9d1079a2a@nixpkgs.nixlore.dev>
References: <476870@nixpkgs.nixlore.dev> <476870.patch.11f9d1079a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476870#discussion_r2659791827
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disktest/package.nix b/pkgs/by-name/di/disktest/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "disktest";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mbuesch";
> +    repo = "disktest";
> +    rev = "disktest-${finalAttrs.version}";

```suggestion
    tag = "disktest-${finalAttrs.version}";
```
