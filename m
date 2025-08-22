From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fill-voids: init at v2.1.0
Date: Fri, 22 Aug 2025 22:45:30 +0000
Message-ID: <435933.rc2294890876@nixpkgs.nixlore.dev>
In-Reply-To: <435933.patch.480c38b5aac4@nixpkgs.nixlore.dev>
References: <435933@nixpkgs.nixlore.dev> <435933.patch.480c38b5aac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435933#discussion_r2294890876
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fill-voids/default.nix b/pkgs/development/python-modules/fill-voids/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Remap, mask, renumber, unique, and in-place transposition of 3D labeled images and point clouds";
> +    homepage = "https://github.com/seung-lab/fill_voids";
> +    license = with lib.licenses; [
> +      gpl3
> +      lgpl3

```suggestion
      gpl3Only
      lgpl3Plus
```
