From: "maxicode2" <maxicode2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] applesauce: init at 0.5.19
Date: Wed, 17 Sep 2025 02:43:26 +0000
Message-ID: <441001.rc2354124734@nixpkgs.nixlore.dev>
In-Reply-To: <441001.rc2328804738@nixpkgs.nixlore.dev>
References: <441001@nixpkgs.nixlore.dev> <441001.rc2328804738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441001#discussion_r2354124734
X-GitHub-Login: maxicode2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/applesauce/package.nix b/pkgs/by-name/ap/applesauce/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    maintainers = with lib.maintainers; [
> +      maxicode
> +    ];
> +    mainProgram = "applesauce";
> +    platforms = [
> +      "aarch64-darwin"
> +      "x86_64-darwin"
> +    ];

The rust library that appleasuce uses is macOS-only. Is this package still acceptable for nixpkgs?
