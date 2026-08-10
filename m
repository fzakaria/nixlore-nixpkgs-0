From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sysd-manager: init at 2.20.10
Date: Mon, 10 Aug 2026 03:12:00 +0000
Message-ID: <550950.rc3746355075@nixpkgs.nixlore.dev>
In-Reply-To: <550950.patch.5b5962bc0e97@nixpkgs.nixlore.dev>
References: <550950@nixpkgs.nixlore.dev> <550950.patch.5b5962bc0e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550950#discussion_r3746355075
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysd-manager/package.nix b/pkgs/by-name/sy/sysd-manager/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    '';
> +
> +  meta = with lib; {
> +    description = "A systemd GUI to manage service, timer, socket and other units.";
> +    homepage = "https://github.com/plrigaux/sysd-manager";
> +    license = licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ plrigaux ];
> +    platforms = platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
```
