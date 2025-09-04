From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zuban: init at 0.0.21
Date: Thu, 04 Sep 2025 14:40:05 +0000
Message-ID: <440133.rc2322426592@nixpkgs.nixlore.dev>
In-Reply-To: <440133.patch.97a073c33043@nixpkgs.nixlore.dev>
References: <440133@nixpkgs.nixlore.dev> <440133.patch.97a073c33043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440133#discussion_r2322426592
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -28905,4 +28911,4 @@
>    };
>    # keep-sorted end
>  }
> -# Keep the list alphabetically sorted.
> +# Keep the list alphabetically sorted.

CI is still failing on this.
Need to fixup the commit and run:

```
nix-shell --run treefmt
```
