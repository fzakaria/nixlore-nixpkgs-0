From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tine-outliner: init at 0.9.2
Date: Wed, 02 Dec 2026 19:48:36 +0000
Message-ID: <581800.rc4775060785@nixpkgs.nixlore.dev>
In-Reply-To: <581800.patch.9f0fbb7f5499@nixpkgs.nixlore.dev>
References: <581800@nixpkgs.nixlore.dev> <581800.patch.9f0fbb7f5499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581800#discussion_r4775060785
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tine-outliner/package.nix b/pkgs/by-name/ti/tine-outliner/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  npmHooks,
> +  pkg-config,
> +  libx11,
> +  libayatana-appindicator,
> +  dbus,
> +  glib,
> +  gtk3,
> +  libsoup_3,

`libgit2` is required to build, and is missing

```suggestion
  libsoup_3,
  libgit2,
```
