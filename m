From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hongdown: init at 0.3.2
Date: Tue, 13 Jan 2026 01:37:48 +0000
Message-ID: <478761.rc2684506098@nixpkgs.nixlore.dev>
In-Reply-To: <478761.patch.d6964203f5af@nixpkgs.nixlore.dev>
References: <478761@nixpkgs.nixlore.dev> <478761.patch.d6964203f5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478761#discussion_r2684506098
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hongdown/package.nix b/pkgs/by-name/ho/hongdown/package.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  name = "hongdown";

```suggestion
  pname = "hongdown";
```
