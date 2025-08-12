From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Tue, 12 Aug 2025 21:44:36 +0000
Message-ID: <433154.rc2271363024@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2271363024
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/README.md b/pkgs/by-name/ni/nixos-init/README.md
> @@ -0,0 +1,66 @@
> [...]
> +
> +A system for the initialization of NixOS.
> +
> +The most important task of nixos-init is to work around the constraints of the
> +Filesystem Hierarchy Standard (FHS) that are imposed by other tools (most
> +importantly systemd itself).
> +
> +The primary design principle is to do the minimal work requird to start

```suggestion
The primary design principle is to do the minimal work required to start
```
