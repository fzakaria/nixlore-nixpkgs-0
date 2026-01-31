From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacefm: drop
Date: Sat, 31 Jan 2026 00:56:42 +0000
Message-ID: <483227.rc2748613269@nixpkgs.nixlore.dev>
In-Reply-To: <483227.patch.2eee48a26512@nixpkgs.nixlore.dev>
References: <483227@nixpkgs.nixlore.dev> <483227.patch.2eee48a26512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483227#discussion_r2748613269
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -132,6 +132,8 @@
>  
>  - All Xfce packages have been moved to top level (e.g. if you previously added `pkgs.xfce.xfce4-whiskermenu-plugin` to `environment.systemPackages`, you will need to change it to `pkgs.xfce4-whiskermenu-plugin`). The `xfce` scope will be removed in NixOS 26.11.
>  
> +- `spacefm` was removed because it appeared to be unmaintained upstream.

Other aliases use a stronger, more confident language. Based on the last commit being made 8 years ago and new issues being opened (one about dead IRC channel), it is unmaintained.
```suggestion
- `spacefm` was removed because it was unmaintained upstream.
```
