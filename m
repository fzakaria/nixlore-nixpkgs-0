From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Thu, 18 Dec 2025 09:25:43 +0000
Message-ID: <471934.rc2630255076@nixpkgs.nixlore.dev>
In-Reply-To: <471934.rc2630249809@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.rc2630249809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2630255076
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peerbanhelper/package.nix b/pkgs/by-name/pe/peerbanhelper/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  version = "9.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "PBH-BTN";
> +    repo = "PeerBanHelper";
> +    rev = "v${version}";
> +    hash = "sha256-zVV7d7NAmECyZr7Pner2bRWwtDxZDs6EJ6VjTmXVSsA=";
> +    leaveDotGit = true;

Needed for `git.properties`
