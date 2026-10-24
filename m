From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Sat, 24 Oct 2026 02:38:19 +0000
Message-ID: <506626.rc4365709234@nixpkgs.nixlore.dev>
In-Reply-To: <506626.patch.b4db3ae05f08@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev> <506626.patch.b4db3ae05f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#discussion_r4365709234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-lpmd/package.nix b/pkgs/by-name/in/intel-lpmd/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    gtk-doc
> +  ];
> +
> +  buildInputs = [
> +    glib
> +    libnl
> +    libxml2
> +    systemd

```suggestion
    systemdLibs
```
Does that work here?
