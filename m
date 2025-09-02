From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hii: init at 1.1.5
Date: Tue, 02 Sep 2025 15:50:45 +0000
Message-ID: <439604.rc2316509033@nixpkgs.nixlore.dev>
In-Reply-To: <439604.patch.b8f97fc431dd@nixpkgs.nixlore.dev>
References: <439604@nixpkgs.nixlore.dev> <439604.patch.b8f97fc431dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439604#discussion_r2316509033
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hii/package.nix b/pkgs/by-name/hi/hii/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/nmeum/hii/";
> +    license = lib.licenses.gpl3Only;
> +    description = "A file-based IRC client inspired by ii";
> +    mainProgram = "hii";
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.unix;
```
