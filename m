From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xray-tun: init at 0.0.8
Date: Tue, 30 Dec 2025 08:12:44 +0000
Message-ID: <475169.rc2652477842@nixpkgs.nixlore.dev>
In-Reply-To: <475169.patch.cf8e87305382@nixpkgs.nixlore.dev>
References: <475169@nixpkgs.nixlore.dev> <475169.patch.cf8e87305382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475169#discussion_r2652477842
X-GitHub-Login: sikmir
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
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
```
Default platforms should be fine here:
https://github.com/NixOS/nixpkgs/blob/971f0b81cbae52869500ac04f96b6f8db75c3ff4/pkgs/build-support/go/module.nix#L408
