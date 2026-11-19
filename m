From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] non-mixer-xt, non-timeline-xt: init at 2.0.15, 2.0.9
Date: Thu, 19 Nov 2026 17:23:39 +0000
Message-ID: <573844.rc4632487415@nixpkgs.nixlore.dev>
In-Reply-To: <573844.patch.5ae635851f1b@nixpkgs.nixlore.dev>
References: <573844@nixpkgs.nixlore.dev> <573844.patch.5ae635851f1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573844#discussion_r4632487415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/non-timeline-xt/package.nix b/pkgs/by-name/no/non-timeline-xt/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    libxrender
> +  ];
> +
> +  cmakeFlags = [ (lib.cmakeBool "NativeOptimizations" false) ];
> +
> +  # Upstream installs timeline/doc/icon.png as a relative symlink to a
> +  # nonexistent share/doc/icons path -- it also still targets the
> +  # pre-rebrand "non-timeline.png" filename, not non-timeline-xt.png.

```suggestion
  # Upstream installs timeline/doc/icon.png as a relative symlink to a nonexistent share/doc/icons path
```
