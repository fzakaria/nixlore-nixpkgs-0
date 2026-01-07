From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] k3s: update all packages
Date: Wed, 07 Jan 2026 20:25:03 +0000
Message-ID: <477410.rc2669968109@nixpkgs.nixlore.dev>
In-Reply-To: <477410.rc2669265291@nixpkgs.nixlore.dev>
References: <477410@nixpkgs.nixlore.dev> <477410.rc2669265291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477410#discussion_r2669968109
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -23,6 +23,8 @@ in
>        }
>      ) extraArgs).overrideAttrs
>        {
> +        # versionCheckHook fails with updated k3s builder
> +        meta.broken = true;

Thanks, that's better!
