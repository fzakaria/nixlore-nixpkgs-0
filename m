From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cec: init at 0.2.8, cecdaemon: init at 1.0.0-unstable-2025-11-12
Date: Sat, 03 Oct 2026 19:02:51 +0000
Message-ID: <464399.rc4174449540@nixpkgs.nixlore.dev>
In-Reply-To: <464399.rc4174097213@nixpkgs.nixlore.dev>
References: <464399@nixpkgs.nixlore.dev> <464399.rc4174097213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464399#discussion_r4174449540
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cecdaemon/package.nix b/pkgs/by-name/ce/cecdaemon/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    owner = "simons-public";
> +    repo = "cecdaemon";
> +    rev = "ac6d1d9edeca4a79dfdfdad1edc8976f3f14c4dd";
> +    hash = "sha256-WGKtOvmWWqKbulCA8hSmNoL/NwJqE6VW8JbcOiKWG04=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

Wow, sorry, I have no idea why I didn't even include links to the relevant PRs. Thank you for checking this!
