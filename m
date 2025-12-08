From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfsprogs-plus: init at 1.0.0
Date: Mon, 08 Dec 2025 03:54:44 +0000
Message-ID: <468548.rc2596953061@nixpkgs.nixlore.dev>
In-Reply-To: <468548.patch.4c6b7bd1ed70@nixpkgs.nixlore.dev>
References: <468548@nixpkgs.nixlore.dev> <468548.patch.4c6b7bd1ed70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468548#discussion_r2596953061
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfsprogs-plus/package.nix b/pkgs/by-name/nt/ntfsprogs-plus/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "NTFS filesystem userspace utilities";
> +    homepage = "https://github.com/ntfsprogs-plus/ntfsprogs-plus";
> +    license = lib.licenses.gpl2Plus;

```suggestion
    license = lib.licenses.gpl2Only;
```

https://github.com/search?q=repo%3Antfsprogs-plus%2Fntfsprogs-plus+gpl&type=code
