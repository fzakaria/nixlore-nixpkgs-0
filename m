From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloudfoundry-cli: added cli plugin support
Date: Sat, 28 Nov 2026 07:23:42 +0000
Message-ID: <573214.rc4726011387@nixpkgs.nixlore.dev>
In-Reply-To: <573214.patch.2316bf3037f3@nixpkgs.nixlore.dev>
References: <573214@nixpkgs.nixlore.dev> <573214.patch.2316bf3037f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573214#discussion_r4726011387
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudfoundry-cli/plugins/multiapps.nix b/pkgs/by-name/cl/cloudfoundry-cli/plugins/multiapps.nix
> @@ -0,0 +1,34 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "cloudfoundry-cli-plugin-multiapps";
> +  version = "3.11.1";

There's a new release.
