From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwi: init at 0.2.0
Date: Mon, 30 Nov 2026 20:12:31 +0000
Message-ID: <581960.rc4744868405@nixpkgs.nixlore.dev>
In-Reply-To: <581960.patch.49c8172d27e9@nixpkgs.nixlore.dev>
References: <581960@nixpkgs.nixlore.dev> <581960.patch.49c8172d27e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581960#discussion_r4744868405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libghostty-vt/package.nix b/pkgs/by-name/li/libghostty-vt/package.nix
> @@ -8,39 +8,30 @@
> [...]
> -  zig_0_16,
> +  zig_0_17,
> +
> +  testers,
> +  runCommand,
> +  nixfmt,
>  
>    optimize ? "ReleaseFast",

```suggestion
```
I don't think this is a good option unless packages regularly require it.
