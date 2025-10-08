From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leetcode-tui: init at 0.5.2
Date: Wed, 08 Oct 2025 20:40:10 +0000
Message-ID: <449988.rc2414986213@nixpkgs.nixlore.dev>
In-Reply-To: <449988.patch.4bdb61159b0c@nixpkgs.nixlore.dev>
References: <449988@nixpkgs.nixlore.dev> <449988.patch.4bdb61159b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449988#discussion_r2414986213
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leetcode-tui/flake.nix b/pkgs/by-name/le/leetcode-tui/flake.nix
> @@ -0,0 +1,31 @@
> +{

so we don't allow embedded flakes in Nixpkgs. You'll have to remove this flake.nix.
