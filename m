From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noxdir: init at 0.9.0
Date: Thu, 25 Sep 2025 05:30:27 +0000
Message-ID: <445937.rc2377776479@nixpkgs.nixlore.dev>
In-Reply-To: <445937.patch.75db06847d30@nixpkgs.nixlore.dev>
References: <445937@nixpkgs.nixlore.dev> <445937.patch.75db06847d30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445937#discussion_r2377776479
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noxdir/package.nix b/pkgs/by-name/no/noxdir/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = with lib; {
> +    description = "Terminal utility for visualizing file system usage.";
> +    homepage = "https://github.com/crumbyte/noxdir";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ruiiiijiiiiang ];
> +    mainProgram = "noxdir";
> +  };

```suggestion
  meta = {
    description = "Terminal utility for visualizing file system usage.";
    homepage = "https://github.com/crumbyte/noxdir";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ ruiiiijiiiiang ];
    mainProgram = "noxdir";
  };
```
