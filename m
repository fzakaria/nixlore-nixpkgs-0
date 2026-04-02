From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psutil_7_1: init at 7.1.2, home-assistant: pin psutil to 7.1.2 for systemmonitor
Date: Thu, 02 Apr 2026 20:14:02 +0000
Message-ID: <505924.rc3030122537@nixpkgs.nixlore.dev>
In-Reply-To: <505924.patch.1c66dc1e45b9@nixpkgs.nixlore.dev>
References: <505924@nixpkgs.nixlore.dev> <505924.patch.1c66dc1e45b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505924#discussion_r3030122537
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psutil/7_1.nix b/pkgs/development/python-modules/psutil/7_1.nix
> @@ -0,0 +1,70 @@
> [...]
> +    owner = "giampaolo";
> +    repo = "psutil";
> +    tag = "release-${version}";
> +    hash = "sha256-LyGnLrq+SzCQmz8/P5DOugoNEyuH0IC7uIp8UAPwH0U=";
> +  };
> +
> +  postPatch = ''
> +    # stick to the old SDK name for now

Why? macOS 12 was released in 2021
