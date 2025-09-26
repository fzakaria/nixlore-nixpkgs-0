From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drgn: init at v0.0.32
Date: Fri, 26 Sep 2025 09:19:29 +0000
Message-ID: <446138.rc2381573707@nixpkgs.nixlore.dev>
In-Reply-To: <446138.patch.ab0831e426f0@nixpkgs.nixlore.dev>
References: <446138@nixpkgs.nixlore.dev> <446138.patch.ab0831e426f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446138#discussion_r2381573707
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkdumpfile/package.nix b/pkgs/by-name/li/libkdumpfile/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  configureFlags = [
> +    "--without-python"
> +  ];
> +
> +  patches = [ ./kdumpid.patch ];
> +
> +  meta = with lib; {
> +    description = "A library for accessing kernel crash dumps";

```suggestion
    description = "Library for accessing kernel crash dumps";
```
