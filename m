From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Thu, 15 Jan 2026 12:47:56 +0000
Message-ID: <471712.rc2694253669@nixpkgs.nixlore.dev>
In-Reply-To: <471712.rc2694248273@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev> <471712.rc2694248273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2694253669
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  };
> +
> +  patches = [
> +    # https://github.com/librelane/librelane/pull/844
> +    (fetchpatch {
> +      name = "fix-click-comatibility";
> +      url = "https://github.com/librelane/librelane/pull/844/changes/5b63efc87b42dfaa131544f1f3d5f220118891a2.patch";
> +      hash = "...";

I committed via iPhone. I will be on the desktop in the the afternoon again.
