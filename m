From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuck: 1.4.2.0 -> 1.5.5.6, refactor, move to pkgs/by-name
Date: Wed, 21 Jan 2026 16:26:02 +0000
Message-ID: <464301.rc2713349855@nixpkgs.nixlore.dev>
In-Reply-To: <464301.patch.f38e26a28b7a@nixpkgs.nixlore.dev>
References: <464301@nixpkgs.nixlore.dev> <464301.patch.f38e26a28b7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464301#discussion_r2713349855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chuck/package.nix b/pkgs/by-name/ch/chuck/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  libjack2,
> +  libpulseaudio,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "1.5.5.6";
> +  pname = "chuck";

```suggestion
  pname = "chuck";
  version = "1.5.5.6";
```
