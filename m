From: "ehrenschwan-gh" <ehrenschwan-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Sun, 11 Jan 2026 14:37:53 +0000
Message-ID: <474068.rc2679635737@nixpkgs.nixlore.dev>
In-Reply-To: <474068.rc2679618870@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.rc2679618870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2679635737
X-GitHub-Login: ehrenschwan-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  pkgs,
> +  lib,
> +  fetchFromGitHub,
> +  testers,
> +  argonaut,

I have copied this from the [k9s package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/k9/k9s/package.nix), which I've used to work of as it is also go and very similar. It is used in the version test. If there is another way to do this I'll gladly change it.
