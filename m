From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gr-dect2: init at 0-unstable-2025-03-16
Date: Fri, 01 May 2026 23:07:22 +0000
Message-ID: <499864.rc3175543410@nixpkgs.nixlore.dev>
In-Reply-To: <499864.patch.b9c2225ad4b2@nixpkgs.nixlore.dev>
References: <499864@nixpkgs.nixlore.dev> <499864.patch.b9c2225ad4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499864#discussion_r3175543410
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gr-dect2/package.nix b/pkgs/by-name/gr/gr-dect2/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    hash = "sha256-zb22toxkVeAeMm3PHRS8crZ1PejjkAhvCFgz30kiPzo=";
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  buildInputs = [
> +    cmake

this should probably go into `nativeBuildInputs`
