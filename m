From: "georgkrause" <georgkrause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tine-outliner: init at 0.9.2
Date: Sun, 08 Nov 2026 10:14:40 +0000
Message-ID: <581800.rc4505845846@nixpkgs.nixlore.dev>
In-Reply-To: <581800.rc4447017766@nixpkgs.nixlore.dev>
References: <581800@nixpkgs.nixlore.dev> <581800.rc4447017766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581800#discussion_r4505845846
X-GitHub-Login: georgkrause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tine-outliner/package.nix b/pkgs/by-name/ti/tine-outliner/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    libayatana-appindicator
> +  ];
> +
> +  buildAndTestSubdir = "src-tauri";
> +
> +  tauriBuildFlags = [
> +    "--features"
> +    "custom-protocol"

Indeed, it was needed before, but now its obsolete. Thank you!
