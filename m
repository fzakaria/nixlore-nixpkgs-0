From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] markdownfmt: init at 1.1-unstable-2023-10-25
Date: Sun, 08 Nov 2026 07:53:06 +0000
Message-ID: <572543.rc4505481800@nixpkgs.nixlore.dev>
In-Reply-To: <572543.patch.b19aaad56d7e@nixpkgs.nixlore.dev>
References: <572543@nixpkgs.nixlore.dev> <572543.patch.b19aaad56d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572543#discussion_r4505481800
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markdownfmt/package.nix b/pkgs/by-name/ma/markdownfmt/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule {
> +  pname = "markdownfmt";
> +  version = "1.1-unstable-2026-10-10"; # Last release is from 12 years ago

The date here would be the date of the last commit
