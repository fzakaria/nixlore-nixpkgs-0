From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcpomatic: init at 2.19.1
Date: Sun, 30 Aug 2026 01:36:56 +0000
Message-ID: <554828.rc3888179237@nixpkgs.nixlore.dev>
In-Reply-To: <554828.patch.678438680f2b@nixpkgs.nixlore.dev>
References: <554828@nixpkgs.nixlore.dev> <554828.patch.678438680f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554828#discussion_r3888179237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcpomatic/libttf.nix b/pkgs/by-name/dc/dcpomatic/libttf.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  meta = {
> +    description = "Limited TTF manipulation library";
> +    homepage = "https://git.carlh.net/cgit/libttf";
> +    license = lib.licenses.gpl2;

Is that gpl2Plus or gpl2Only?
