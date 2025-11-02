From: "greedoftheendless" <greedoftheendless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wifitui : init at 0.7.1
Date: Sun, 02 Nov 2025 09:38:28 +0000
Message-ID: <452665.rc2484608520@nixpkgs.nixlore.dev>
In-Reply-To: <452665.rc2442660498@nixpkgs.nixlore.dev>
References: <452665@nixpkgs.nixlore.dev> <452665.rc2442660498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452665#discussion_r2484608520
X-GitHub-Login: greedoftheendless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifitui/package.nix b/pkgs/by-name/wi/wifitui/package.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub
> +}: buildGoModule rec {
> +  pname = "wifitui";
> +  version = "unstable";

I thght instead of going with fixed version numbers, going with unstable means it will be the latest always. I thght this helps me to not always be updated when the version changes.

Or am I wrong?
