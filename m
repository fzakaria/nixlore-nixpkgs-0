From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microhs: init at 0.14.21.0
Date: Wed, 05 Nov 2025 11:31:30 +0000
Message-ID: <458599.rc2494078208@nixpkgs.nixlore.dev>
In-Reply-To: <458599.patch.5d3f02782f21@nixpkgs.nixlore.dev>
References: <458599@nixpkgs.nixlore.dev> <458599.patch.5d3f02782f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458599#discussion_r2494078208
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microhs/test-hello-world.nix b/pkgs/by-name/mi/microhs/test-hello-world.nix
> @@ -0,0 +1,44 @@
> +{
> +  stdenv,
> +  microhs,
> +  writeTextDir,
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "MicroHS";

```suggestion
  name = " microhs-hello-world";
```
