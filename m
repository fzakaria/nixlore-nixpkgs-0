From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uradvd: init at 0-unstable-2025-08-16
Date: Thu, 11 Sep 2025 12:19:46 +0000
Message-ID: <441481.rc2340557009@nixpkgs.nixlore.dev>
In-Reply-To: <441481.patch.0ebca7541f59@nixpkgs.nixlore.dev>
References: <441481@nixpkgs.nixlore.dev> <441481.patch.0ebca7541f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441481#discussion_r2340557009
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tiny IPv6 Router Advertisement Daemon";
> +    homepage = "https://github.com/freifunk-gluon/uradvd";
> +    license = licenses.bsd2;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ aiyion ];

```suggestion
    maintainers = with lib.maintainers; [ aiyion ];
```
