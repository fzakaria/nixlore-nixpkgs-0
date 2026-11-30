From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwi: init at 0.2.0
Date: Mon, 30 Nov 2026 20:13:46 +0000
Message-ID: <581960.rc4744882466@nixpkgs.nixlore.dev>
In-Reply-To: <581960.patch.edbbbf77ce7b@nixpkgs.nixlore.dev>
References: <581960@nixpkgs.nixlore.dev> <581960.patch.edbbbf77ce7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581960#discussion_r4744882466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kw/kwi/package.nix b/pkgs/by-name/kw/kwi/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  };
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +  doCheck = false; # Requires fontconfig, dbus with a session.conf, etc
> +  doInstallCheck = true;
> +  separateDebugInfo = true;
> +  enableParallelBuilding = true;

```suggestion
```
