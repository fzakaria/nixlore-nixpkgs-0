From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargz-snapshotter: init at 0.17.0
Date: Fri, 08 Aug 2025 17:36:52 +0000
Message-ID: <432055.rc2263654437@nixpkgs.nixlore.dev>
In-Reply-To: <432055.patch.53ffab1718a2@nixpkgs.nixlore.dev>
References: <432055@nixpkgs.nixlore.dev> <432055.patch.53ffab1718a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432055#discussion_r2263654437
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stargz-snapshotter/package.nix b/pkgs/by-name/st/stargz-snapshotter/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      lazy pulling of container images. It allows containers to launch
> +      faster because the snapshotter can start containers before completing
> +      the image pull.
> +    '';
> +    homepage = "https://github.com/containerd/stargz-snapshotter";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ malt3 ];
> +    platforms = platforms.linux;

```suggestion
  meta = {
    description = "Fast container image distribution plugin with lazy pulling";
    longDescription = ''
      Stargz Snapshotter is a containerd snapshotter plugin which enables
      lazy pulling of container images. It allows containers to launch
      faster because the snapshotter can start containers before completing
      the image pull.
    '';
    homepage = "https://github.com/containerd/stargz-snapshotter";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ malt3 ];
    platforms = lib.platforms.linux;
```
with lib is outdate
