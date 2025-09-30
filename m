From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Tue, 30 Sep 2025 22:50:04 +0000
Message-ID: <431371.rc2393003875@nixpkgs.nixlore.dev>
In-Reply-To: <431371.rc2366116048@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.rc2366116048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2393003875
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +
> +  buildInputs = libraries;
> +  dontWrapQtApps = true;
> +
> +  installPhase = ''
> +      runHook preUnpack
> +    dpkg -x $src .
> +    mv opt/apps/com.alibabainc.dingtalk/files/version version

Why not modify it?
