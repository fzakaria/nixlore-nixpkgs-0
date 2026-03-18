From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dovecot: init at 2.4.2
Date: Wed, 18 Mar 2026 04:48:35 +0000
Message-ID: <500892.rc2950861917@nixpkgs.nixlore.dev>
In-Reply-To: <500892.patch.5cf87fa23676@nixpkgs.nixlore.dev>
References: <500892@nixpkgs.nixlore.dev> <500892.patch.5cf87fa23676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500892#discussion_r2950861917
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix b/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
> @@ -4,7 +4,8 @@
>    fetchFromGitHub,
>    autoreconfHook,
>    pkg-config,
> -  dovecot,
> +  # part of dovecot 2.4+

```suggestion
  # this plugin is built into Dovecot since 2.4,
  # therefore this external package is only necessary for 2.3
```

I was initially confused reading this so it might be worth making it a bit clearer.
