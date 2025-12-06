From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfsprogs-plus: init at 1.0.0
Date: Sat, 06 Dec 2025 22:56:03 +0000
Message-ID: <468548.rc2595643150@nixpkgs.nixlore.dev>
In-Reply-To: <468548.patch.4c6b7bd1ed70@nixpkgs.nixlore.dev>
References: <468548@nixpkgs.nixlore.dev> <468548.patch.4c6b7bd1ed70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468548#discussion_r2595643150
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfsprogs-plus/package.nix b/pkgs/by-name/nt/ntfsprogs-plus/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = with lib; {
> +    description = "NTFS filesystem userspace utilities";
> +    homepage = "https://github.com/ntfsprogs-plus/ntfsprogs-plus";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ ccicnce113424 ];
> +    platforms = platforms.unix;

```suggestion
  meta = {
    description = "NTFS filesystem userspace utilities";
    homepage = "https://github.com/ntfsprogs-plus/ntfsprogs-plus";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ ccicnce113424 ];
    platforms = lib.platforms.unix;
```
