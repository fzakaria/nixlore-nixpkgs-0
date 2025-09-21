From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Sun, 21 Sep 2025 05:47:14 +0000
Message-ID: <431371.rc2365960222@nixpkgs.nixlore.dev>
In-Reply-To: <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2365960222
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,277 @@
> [...]
> +  udev,
> +  util-linux,
> +  gst_all_1,
> +  ...
> +}@args:
> +
> +let
> +  libraries = [

Don't add variables that are only used once, use them directly below
