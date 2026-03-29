From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Sun, 29 Mar 2026 11:23:52 +0000
Message-ID: <501366.rc3006052636@nixpkgs.nixlore.dev>
In-Reply-To: <501366.patch.26e9b1967982@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.patch.26e9b1967982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3006052636
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  env = {
> +    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
> +  };
> +
> +  patches = [
> +    (fetchpatch2 {
> +      name = "skip-404-missing-files-on-download.patch";
> +      url = "https://github.com/gilbertobrambilla/webeep-sync/commit/39f688799cd44817a65905d930bf182fd824c5ee.patch?full_index=1";

This got merged upstream
