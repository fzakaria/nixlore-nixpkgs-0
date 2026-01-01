From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xray-tun: init at 0.0.8
Date: Thu, 01 Jan 2026 09:11:05 +0000
Message-ID: <475169.rc2656200069@nixpkgs.nixlore.dev>
In-Reply-To: <475169.patch.cf8e87305382@nixpkgs.nixlore.dev>
References: <475169@nixpkgs.nixlore.dev> <475169.patch.cf8e87305382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475169#discussion_r2656200069
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xray-tun/package.nix b/pkgs/by-name/xr/xray-tun/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = {
> +    description = "CLI Xray VPN client";
> +    homepage = "https://github.com/goxray/tun";
> +    license = lib.licenses.mit;
> +    mainProgram = "xray-tun";
> +    maintainers = with lib.maintainers; [ lalala ];
> +    platforms = lib.platforms.all;

```suggestion
```

`buildGoModule` sets available platforms
