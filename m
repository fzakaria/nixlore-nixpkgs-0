From: "simon-wg" <simon-wg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Thu, 16 Oct 2025 10:45:36 +0000
Message-ID: <452315.rc2435428510@nixpkgs.nixlore.dev>
In-Reply-To: <452315.rc2434462536@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.rc2434462536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2435428510
X-GitHub-Login: simon-wg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace-frozen/package.nix b/pkgs/by-name/mo/monaspace-frozen/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  src = fetchzip {
> +    url = "https://github.com/githubnext/monaspace/releases/download/v${finalAttrs.version}/monaspace-frozen-v${finalAttrs.version}.zip";
> +    stripRoot = false;
> +    hash = "sha256-76YGCy9dL3cu20hxK1lUb/WaLac5bc/yCqIT7e1Z1rM=";
> +  };
> +
> +  outputs = [
> +    "out"

No, you're right, this was a remnant from when it had both regular and webfonts. Will fix.
