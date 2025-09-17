From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lampghost: init at 0.3.1
Date: Wed, 17 Sep 2025 16:29:10 +0000
Message-ID: <439591.rc2356082350@nixpkgs.nixlore.dev>
In-Reply-To: <439591.patch.17a544d22035@nixpkgs.nixlore.dev>
References: <439591@nixpkgs.nixlore.dev> <439591.patch.17a544d22035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439591#discussion_r2356082350
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lampghost/package.nix b/pkgs/by-name/la/lampghost/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +    webkitgtk_4_1
> +    webkitgtk_4_1.dev
> +    gtk4
> +    gtk4.dev
> +    libsoup_3
> +    libsoup_3.dev
> +  ]
> +  ++ lib.optionals stdenv.isLinux [

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isLinux [
```
