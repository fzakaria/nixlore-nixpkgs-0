From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrtag: init at 0.15.0
Date: Thu, 31 Jul 2025 02:18:31 +0000
Message-ID: <429725.rc2244203023@nixpkgs.nixlore.dev>
In-Reply-To: <429725.patch.5407242cb19e@nixpkgs.nixlore.dev>
References: <429725@nixpkgs.nixlore.dev> <429725.patch.5407242cb19e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429725#discussion_r2244203023
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrtag/package.nix b/pkgs/by-name/wr/wrtag/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:

```suggestion
  nix-update-script,
  testers,
}:

```
